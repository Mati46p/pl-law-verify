import PlLaw.Ext

/-! DU/2004/2703: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_2703
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/149" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/363" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/42" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/497" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1386" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1326" => .uchylony
  | "DU/2003/1840" => .obowiazujacy
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2003/1953" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2390" => .uchylony
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨36, "DU/1981/122"⟩, ⟨39, "DU/1982/230"⟩, ⟨42, "DU/1983/173"⟩, ⟨43, "DU/1985/49"⟩, ⟨44, "DU/1985/60"⟩, ⟨47, "DU/1990/179"⟩, ⟨54, "DU/1990/462"⟩, ⟨55, "DU/1991/149"⟩, ⟨56, "DU/1991/131"⟩, ⟨57, "DU/1991/335"⟩, ⟨58, "DU/1991/400"⟩, ⟨60, "DU/1991/425"⟩, ⟨73, "DU/1992/428"⟩, ⟨81, "DU/1994/363"⟩, ⟨82, "DU/1994/627"⟩, ⟨88, "DU/1995/243"⟩, ⟨89, "DU/1995/439"⟩, ⟨90, "DU/1996/42"⟩, ⟨105, "DU/1996/497"⟩, ⟨106, "DU/1996/492"⟩, ⟨107, "DU/1996/561"⟩, ⟨108, "DU/1996/703"⟩, ⟨111, "DU/1997/557"⟩, ⟨114, "DU/1997/602"⟩, ⟨117, "DU/1997/604"⟩, ⟨120, "DU/1997/769"⟩, ⟨124, "DU/1997/777"⟩, ⟨131, "DU/1997/884"⟩, ⟨134, "DU/1999/1255"⟩, ⟨137, "DU/2000/1099"⟩, ⟨141, "DU/2001/627"⟩, ⟨159, "DU/2001/1070"⟩, ⟨160, "DU/2001/1353"⟩, ⟨161, "DU/2001/1371"⟩, ⟨164, "DU/2001/1381"⟩, ⟨167, "DU/2002/253"⟩, ⟨168, "DU/2002/676"⟩, ⟨174, "DU/2002/804"⟩, ⟨175, "DU/2002/1112"⟩, ⟨187, "DU/2002/1386"⟩, ⟨188, "DU/2003/1152"⟩, ⟨194, "DU/2003/1840"⟩, ⟨195, "DU/2003/1936"⟩, ⟨196, "DU/2003/1953"⟩, ⟨199, "DU/2003/2050"⟩, ⟨208, "DU/2004/287"⟩, ⟨212, "DU/2004/593"⟩, ⟨215, "DU/2004/622"⟩, ⟨238, "DU/1985/60"⟩, ⟨238, "DU/1994/627"⟩, ⟨239, "DU/1997/777"⟩, ⟨240, "DU/2003/1840"⟩, ⟨244, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/1014"⟩, ⟨59, "DU/1991/408"⟩, ⟨76, "DU/1994/1"⟩, ⟨77, "DU/1994/96"⟩, ⟨93, "DU/1996/283"⟩, ⟨94, "DU/1996/405"⟩, ⟨104, "DU/1996/493"⟩, ⟨123, "DU/1997/754"⟩, ⟨132, "DU/1999/483"⟩, ⟨133, "DU/1999/802"⟩, ⟨138, "DU/2000/1156"⟩, ⟨150, "DU/2001/804"⟩, ⟨154, "DU/2001/1229"⟩, ⟨158, "DU/2001/1403"⟩, ⟨189, "DU/2003/1299"⟩, ⟨190, "DU/2003/1326"⟩, ⟨200, "DU/2004/94"⟩, ⟨207, "DU/2004/177"⟩, ⟨218, "DU/2004/1001"⟩, ⟨221, "DU/2004/1800"⟩, ⟨224, "DU/2004/2390"⟩, ⟨242, "DU/2000/852"⟩, ⟨244, "DU/1996/405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_2703
