import PlLaw.Ext

/-! DU/2019/1694: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1694
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2018/1958" => .uchylony
  | "DU/2018/1987" => .uchylony
  | "DU/2018/2399" => .obowiazujacy
  | "DU/2019/1120" => .uchylony
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1255" => .obowiazujacy
  | "DU/2019/1373" => .uchylony
  | "DU/2019/1394" => .obowiazujacy
  | "DU/2019/150" => .obowiazujacy
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/676" => .uchylony
  | "DU/2019/679" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2399"⟩, ⟨0, "DU/2019/150"⟩, ⟨0, "DU/2019/679"⟩, ⟨0, "DU/2019/1255"⟩, ⟨0, "DU/1997/555"⟩, ⟨154, "DU/2019/679"⟩, ⟨154, "DU/1997/557"⟩, ⟨160, "DU/1999/930"⟩, ⟨161, "DU/2019/1123"⟩, ⟨161, "DU/2019/1556"⟩, ⟨161, "DU/2001/1148"⟩, ⟨167, "DU/2019/1394"⟩, ⟨167, "DU/2019/1590"⟩, ⟨167, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1987"⟩, ⟨154, "DU/2019/676"⟩, ⟨160, "DU/2018/1958"⟩, ⟨161, "DU/2019/1120"⟩, ⟨167, "DU/2019/1373"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1694
