import PlLaw.Ext

/-! DU/2002/1146: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1146
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1997/518" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/486" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1152" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1127" => .obowiazujacy
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2001/1075" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1354" => .uchylony
  | "DU/2001/1363" => .uchylony
  | "DU/2001/1405" => .obowiazujacy
  | "DU/2001/1509" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/538" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/784" => .uchylony
  | "DU/2001/84" => .uchylony
  | "DU/2001/854" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/968" => .obowiazujacy
  | "DU/2002/199" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/715" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/980" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/717"⟩, ⟨0, "DU/1999/1152"⟩, ⟨0, "DU/2000/239"⟩, ⟨0, "DU/2000/1127"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2001/301"⟩, ⟨0, "DU/2001/538"⟩, ⟨0, "DU/2001/1075"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/2001/1405"⟩, ⟨0, "DU/2001/1805"⟩, ⟨0, "DU/2002/676"⟩, ⟨0, "DU/1974/141"⟩, ⟨90, "DU/2001/1405"⟩, ⟨90, "DU/1991/234"⟩, ⟨101, "DU/2000/703"⟩, ⟨101, "DU/2000/816"⟩, ⟨101, "DU/2000/1104"⟩, ⟨101, "DU/2000/1228"⟩, ⟨101, "DU/2000/1324"⟩, ⟨101, "DU/2001/27"⟩, ⟨101, "DU/2001/64"⟩, ⟨101, "DU/2001/539"⟩, ⟨101, "DU/2001/961"⟩, ⟨101, "DU/2001/968"⟩, ⟨101, "DU/2001/1117"⟩, ⟨101, "DU/2001/1150"⟩, ⟨101, "DU/2001/1190"⟩, ⟨101, "DU/2001/1509"⟩, ⟨101, "DU/2002/199"⟩, ⟨101, "DU/2002/253"⟩, ⟨101, "DU/2002/676"⟩, ⟨101, "DU/2002/715"⟩, ⟨101, "DU/2002/804"⟩, ⟨101, "DU/1991/350"⟩, ⟨107, "DU/1996/561"⟩, ⟨107, "DU/1996/686"⟩, ⟨107, "DU/1997/518"⟩, ⟨107, "DU/1997/770"⟩, ⟨107, "DU/1998/486"⟩, ⟨107, "DU/1998/717"⟩, ⟨107, "DU/1994/163"⟩, ⟨121, "DU/1974/141"⟩, ⟨122, "DU/1974/141"⟩, ⟨124, "DU/1974/141"⟩, ⟨125, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/94"⟩, ⟨0, "DU/2000/489"⟩, ⟨0, "DU/2001/84"⟩, ⟨0, "DU/2001/1354"⟩, ⟨79, "DU/2002/980"⟩, ⟨79, "DU/1990/19"⟩, ⟨90, "DU/2001/854"⟩, ⟨90, "DU/2001/1080"⟩, ⟨101, "DU/2000/176"⟩, ⟨101, "DU/2000/270"⟩, ⟨101, "DU/2001/764"⟩, ⟨101, "DU/2001/784"⟩, ⟨101, "DU/2001/1363"⟩, ⟨107, "DU/1996/335"⟩, ⟨107, "DU/1996/647"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1146
