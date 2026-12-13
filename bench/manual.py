#!/usr/bin/env python3
"""manual.py -- the FORT370 reference manual (docs/manual): its examples
held to the compiler, and the book made from its chapters.

    python3 -I bench/manual.py check          # every example, by out/f77
    python3 -I bench/manual.py build [html|pdf|all]
    python3 -I bench/manual.py run            # the .run examples on MVS

The chapters are docs/manual/*.md in the order docs/manual/manual.yaml
lists them.  An example is a fenced code block whose first class is
`fortran`; what it must do is in its other classes and attributes, by
the return code FORT370 ends with (IBM's scale, FORTRAN H's):

    ```{.fortran .compile}  a whole source: return code 0, no message
    ```{.fortran .warn expect="without an END"}
                            return code 4, with that message
    ```{.fortran .error expect="never defined"}
                            return code 8, with that message
    ```{.fortran .limit expect="too large"}
                            return code 12, with that message
    ```{.fortran}           a fragment: shown, not compiled
    ```{.fortran ... opts="XREF,MAP"}
                            compiled with those options (PARM)
    ```{.fortran .compile .run}
                            also run on MVS by `run`: the code block
                            after it, ```{.output}```, is what the GO
                            step prints on unit 6 (FT06F001), carriage
                            control applied, blank lines before the
                            first line and trailing blanks aside; a
                            ```{.input}``` block between them is the GO
                            step's unit 5 (FT05F001);
                            dd="NAME spec;NAME spec" adds GO step DDs
                            (`FT07F001 SYSOUT=Z`, `FT10F001 UNIT=SYSDA,...`)

An example is source in the fixed form: label in columns 1-5,
continuation in 6, the statement in 7-72.  `check` holds every line of
every code block to 72 columns.  It runs in `make test` and needs only
the host compiler; `run` needs TK5 up, ~/mvsops/bin's tk5-run, and the
runtime library HERC01.FORT370.F77RT on the guest (bench/clg-test.py
--install puts it there).

`build` writes out/manual/fort370.md (the chapters joined, the commit in
the title block), fort370.html by the host's pandoc, and fort370.pdf by
pandoc and xelatex in a container (podman, the image localhost/pandoc,
--network=none: no TeX on the host).
"""
import os, re, shutil, subprocess, sys, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MAN = os.path.join(ROOT, 'docs', 'manual')
OUT = os.path.join(ROOT, 'out', 'manual')
F77 = os.path.join(ROOT, 'out', 'f77.exe' if os.name == 'nt' else 'f77')
RTLIB = 'HERC01.FORT370.F77RT'
RC = {'compile': 0, 'warn': 4, 'error': 8, 'limit': 12}


def config():
    """manual.yaml: a few `key: value` lines and a `chapters:` list of
    `- file.md` (no YAML library: the stdlib only)."""
    meta, chapters, inlist = {}, [], False
    for line in open(os.path.join(MAN, 'manual.yaml'), encoding='utf-8'):
        line = line.rstrip('\n')
        if not line.strip() or line.lstrip().startswith('#'):
            continue
        if line.startswith('chapters:'):
            inlist = True
            continue
        if inlist and line.lstrip().startswith('- '):
            chapters.append(line.lstrip()[2:].split('#')[0].strip())
            continue
        inlist = False
        k, _, v = line.partition(':')
        meta[k.strip()] = v.strip().strip('"')
    return meta, chapters


FENCE = re.compile(r'^```\{([^}]*)\}[ \t]*\n(.*?)^```[ \t]*$', re.M | re.S)
ATTR = re.compile(r'(\.[\w-]+)|(#[\w-]+)|([\w-]+)="([^"]*)"')
CODE = re.compile(r'^```[^\n]*\n(.*?)^```[ \t]*$', re.M | re.S)
INPUT = re.compile(r'\s*```\{\.input\}[ \t]*\n(.*?)^```[ \t]*$', re.M | re.S)
OUTPUT = re.compile(r'\s*```\{\.output\}[ \t]*\n(.*?)^```[ \t]*$', re.M | re.S)


def long_lines(path):
    """Lines of code blocks past 72 columns: past a card's statement
    field, and past what the PDF's page holds (code is not broken)."""
    text = open(path, encoding='utf-8').read()
    for m in CODE.finditer(text):
        first = text.count('\n', 0, m.start(1)) + 1
        for i, l in enumerate(m.group(1).split('\n')):
            if len(l) > 72:
                yield first + i


def parse(head):
    classes, attrs = [], {}
    for c, i, k, v in ATTR.findall(head):
        if c: classes.append(c[1:])
        elif k: attrs[k] = v
    return classes, attrs


def examples(path):
    text = open(path, encoding='utf-8').read()
    for m in FENCE.finditer(text):
        classes, attrs = parse(m.group(1))
        if not classes or classes[0] != 'fortran':
            continue
        line = text.count('\n', 0, m.start()) + 1
        yield line, classes[1:], attrs, m.group(2), text, m.end()


def compile_one(src, opts=None):
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, 'ex.f')
        open(p, 'w', encoding='utf-8').write(src)
        cmd = [F77] + (['-p', opts] if opts else []) + [p, os.path.join(d, 'ex.asm')]
        r = subprocess.run(cmd, capture_output=True, text=True, cwd=d)
        asm = os.path.join(d, 'ex.asm')
        text = open(asm, encoding='utf-8').read() if os.path.exists(asm) else None
        return r.returncode, r.stderr.replace(p, 'ex.f').strip(), text


def check():
    if not os.path.exists(F77):
        sys.exit('manual: out/f77 is not built (make)')
    meta, chapters = config()
    n = bad = 0
    for ch in chapters:
        path = os.path.join(MAN, ch)
        for line in long_lines(path):
            bad += 1
            print(f'FAIL {ch}:{line}: a line of code past 72 columns')
        for line, cls, attrs, src, _, _ in examples(path):
            kinds = [c for c in cls if c in RC]
            if not kinds:
                continue                       # a fragment
            k, want = kinds[0], attrs.get('expect', '')
            n += 1
            rc, msg, _ = compile_one(src, attrs.get('opts'))
            why = None
            if rc != RC[k]:
                why = f'expected return code {RC[k]}, got {rc}: {msg[:200]}'
            elif k == 'compile' and msg:
                why = f'expected no message, got: {msg[:200]}'
            elif k != 'compile' and want not in msg:
                why = f'expected "{want}", got: {msg[:200]}'
            if why:
                bad += 1
                print(f'FAIL {ch}:{line}: {why}')
    print(f'manual: {n} examples, {bad} failures')
    return bad == 0


def runs():
    """The .run examples: (name, chapter:line, source, expected lines,
    input, dd, opts)."""
    meta, chapters = config()
    for ch in chapters:
        k = 0
        for line, cls, attrs, src, text, end in examples(os.path.join(MAN, ch)):
            if 'run' not in cls:
                continue
            where = f'{ch}:{line}'
            inp = INPUT.match(text, end)
            o = OUTPUT.match(text, inp.end() if inp else end)
            if not o:
                yield None, where, None, None, None, None, None
                continue
            name = 'M' + ch[:2] + chr(ord('A') + k)
            k += 1
            yield (name, where, src, o.group(1).rstrip('\n').split('\n'),
                   inp.group(1) if inp else None, attrs.get('dd'), attrs.get('opts'))


def mark(label):
    return ('//%-8s EXEC PGM=IEBGENER,COND=EVEN\n//SYSPRINT DD DUMMY\n//SYSIN    DD DUMMY\n'
            '//SYSUT2   DD SYSOUT=Z\n//SYSUT1   DD *\n@@MANUAL %s\n/*\n') % (label[:8], label)


def job(jobname, items):
    """One job: per example, a marker, IFOX00, IEWL, GO, a marker.
    Nothing but the GO step and the markers prints: the listings are
    DUMMY, so the GO step's print is what lies between its markers."""
    out = ['//%-8s JOB (001),\'FORT370 MANUAL\',\n' % jobname,
           '//             CLASS=A,MSGCLASS=Z,MSGLEVEL=(1,1),\n',
           '//             USER=HERC01,PASSWORD=@HERC01PW@\n']
    for name, asm, inp, dd in items:
        s = name[1:]
        out.append(mark(name + 'B'))
        out.append('//A%-7s EXEC PGM=IFOX00,PARM=\'OBJ,NODECK\',REGION=1024K,\n'
                   '//            COND=EVEN\n'
                   '//SYSLIB   DD DSN=SYS1.MACLIB,DISP=SHR\n'
                   '//SYSGO    DD DSN=&&OBJ,DISP=(NEW,PASS),UNIT=SYSDA,\n'
                   '//            SPACE=(TRK,(15,5)),\n'
                   '//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=3120)\n'
                   '//SYSUT1   DD UNIT=SYSDA,SPACE=(CYL,(5,5))\n'
                   '//SYSUT2   DD UNIT=SYSDA,SPACE=(CYL,(5,5))\n'
                   '//SYSUT3   DD UNIT=SYSDA,SPACE=(CYL,(5,5))\n'
                   '//SYSPRINT DD DUMMY\n//SYSIN    DD *\n' % s
                   + (asm if asm.endswith('\n') else asm + '\n') + '/*\n')
        out.append('//L%-7s EXEC PGM=IEWL,PARM=\'LET\',REGION=2048K,\n'
                   '//            COND=((8,LE,A%s),EVEN)\n'
                   '//SYSLIN   DD DSN=&&OBJ,DISP=(OLD,DELETE)\n'
                   '//SYSLIB   DD DSN=%s,DISP=SHR\n'
                   '//SYSLMOD  DD DSN=&&LOAD(GO),DISP=(NEW,PASS),UNIT=SYSDA,\n'
                   '//            SPACE=(TRK,(30,10,5))\n'
                   '//SYSUT1   DD UNIT=SYSDA,SPACE=(CYL,(5,5))\n'
                   '//SYSPRINT DD DUMMY\n' % (s, s, RTLIB))
        out.append('//G%-7s EXEC PGM=*.L%s.SYSLMOD,REGION=4096K,\n'
                   '//            COND=((8,LE,A%s),(8,LE,L%s),EVEN)\n'
                   '//FT06F001 DD SYSOUT=Z,OUTLIM=5000,\n'
                   '//            DCB=(RECFM=FBA,LRECL=133,BLKSIZE=133)\n'
                   '//SYSTERM  DD SYSOUT=Z\n'
                   % (s, s, s, s))
        for d in (dd or '').split(';'):
            d = d.strip()
            if d:
                n, _, spec = d.partition(' ')
                out.append('//%-8s DD %s\n' % (n, spec.strip()))
        if inp is not None:
            out.append('//FT05F001 DD *\n' + inp + ('' if inp.endswith('\n') else '\n') + '/*\n')
        out.append('//D%-7s EXEC PGM=IEFBR14,COND=EVEN\n'
                   '//D        DD DSN=&&LOAD,DISP=(OLD,DELETE)\n' % s)
        out.append(mark(name + 'E'))
    return ''.join(out)


def run():
    """Each .run example on MVS (TK5 up), what it prints held to the
    {.output} block after it."""
    tk5 = shutil.which('tk5-run') or os.path.expanduser('~/mvsops/bin/tk5-run')
    if not os.path.exists(tk5):
        sys.exit('manual: tk5-run not found (~/mvsops/bin)')
    d = os.path.join(OUT, 'run')
    os.makedirs(d, exist_ok=True)
    todo, bad = [], 0
    for name, where, src, want, inp, dd, opts in runs():
        if name is None:
            print(f'FAIL {where}: a .run example with no {{.output}} block after it')
            bad += 1
            continue
        rc, msg, asm = compile_one(src, opts)
        if asm is None or rc > 4:
            print(f'FAIL {where}: does not compile, return code {rc}: {msg[:200]}')
            bad += 1
            continue
        todo.append((name, where, want, asm, inp, dd))
    for i in range(0, len(todo), 12):        # five steps an example
        part = todo[i:i + 12]
        jcl = os.path.join(d, 'MAN%02d.jcl' % (i // 12))
        res = jcl[:-4] + '.out'
        open(jcl, 'w', encoding='utf-8').write(
            job('MAN%02d' % (i // 12), [(t[0], t[3], t[4], t[5]) for t in part]))
        subprocess.run([tk5, jcl, res], capture_output=True)
        try:
            text = open(res, encoding='utf-8', errors='replace').read().replace('\f', '\n')
        except OSError:
            text = ''
        for name, where, want, *_ in part:
            m = re.search(r'@@MANUAL %sB[^\n]*\n(.*?)^[^\n]*@@MANUAL %sE' % (name, name),
                          text, re.S | re.M)
            got = [l.rstrip() for l in (m.group(1).split('\n') if m else [])]
            while got and not got[0]: got.pop(0)
            while got and not got[-1]: got.pop()
            want = [l.rstrip() for l in want]
            if not m or got != want:
                bad += 1
                print(f'FAIL {where} ({name}): {"no output found" if not m else "the print differs"}')
                for l in got: print('   got | ' + l)
                for l in want: print('  want | ' + l)
    print(f'manual: {len(todo)} run on MVS, {bad} failures')
    return bad == 0


def assemble():
    meta, chapters = config()
    os.makedirs(OUT, exist_ok=True)
    commit = subprocess.run(['git', '-C', ROOT, 'log', '-1', '--format=%h %cs'],
                            capture_output=True, text=True).stdout.split()
    head = ['---']
    for k in ('title', 'subtitle', 'author'):
        if k in meta:
            head.append(f'{k}: "{meta[k]}"')
    if commit:
        head.append(f'date: "{meta.get("status", "")} -- from {commit[0]}, {commit[1]}"')
    head.append('---\n')
    parts = ['\n'.join(head)]
    for ch in chapters:
        parts.append(open(os.path.join(MAN, ch), encoding='utf-8').read().rstrip('\n') + '\n')
    md = os.path.join(OUT, 'fort370.md')
    open(md, 'w', encoding='utf-8').write('\n'.join(parts))
    return md


def build(what):
    md = assemble()
    common = ['-f', 'markdown', '--toc', '--toc-depth=2', '--number-sections']
    if what in ('html', 'all'):
        r = subprocess.run(['pandoc'] + common + [
            '-s', '--embed-resources', '--css', os.path.join(MAN, 'manual.css'),
            md, '-o', os.path.join(OUT, 'fort370.html')])
        if r.returncode: sys.exit('manual: pandoc (html) failed')
        print('manual: out/manual/fort370.html')
    if what in ('pdf', 'all'):
        rel = lambda p: os.path.relpath(p, ROOT)
        r = subprocess.run(['podman', 'run', '--rm', '--network=none',
                            '-v', f'{ROOT}:/data', '-w', '/data', 'localhost/pandoc'] + common + [
            '--pdf-engine=xelatex',
            '-V', 'documentclass=report', '-V', 'papersize=letter',
            '-V', 'geometry=margin=1in', '-V', 'fontsize=10pt',
            '-V', 'mainfont=DejaVu Serif', '-V', 'sansfont=DejaVu Sans',
            '-V', 'monofont=DejaVu Sans Mono', '-V', 'monofontoptions=Scale=0.85',
            '-V', 'colorlinks=true',
            '--include-in-header', rel(os.path.join(MAN, 'header.tex')),
            rel(md), '-o', rel(os.path.join(OUT, 'fort370.pdf'))])
        if r.returncode: sys.exit('manual: pandoc (pdf, in the container) failed')
        print('manual: out/manual/fort370.pdf')


def main():
    a = sys.argv[1:]
    if not a: sys.exit(__doc__)
    if a[0] == 'check':
        sys.exit(0 if check() else 1)
    if a[0] == 'run':
        sys.exit(0 if run() else 1)
    if a[0] == 'build':
        build(a[1] if len(a) > 1 else 'all')
        return
    sys.exit(__doc__)


if __name__ == '__main__':
    main()
