from pathlib import Path
import subprocess,shutil,sys
p=None
for mode in ('write','read','verify'):
 scenario='1,1,0,30,25,42,b121'+mode
 dest=Path('build-windows/test-gameplay-'+scenario.replace(',','-'))
 dest.mkdir(exist_ok=True)
 if p: shutil.copyfile(p,dest/'NuclearThrone.sav')
 subprocess.run([sys.executable,'run_gameplay_checks.py',scenario],check=True)
 p=dest/'NuclearThrone.sav'
