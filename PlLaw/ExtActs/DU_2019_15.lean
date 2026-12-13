import PlLaw.Ext

/-! DU/2019/15: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_15
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2017/2067" => .uchylony
  | "DU/2017/2195" => .uchylony
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1834" => .uchylony
  | "DU/2018/2216" => .uchylony
  | "DU/2018/481" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/912" => .obowiazujacy
  | "DU/2018/917" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/179"⟩, ⟨16, "DU/1996/491"⟩, ⟨17, "DU/2018/650"⟩, ⟨17, "DU/2018/1115"⟩, ⟨17, "DU/2018/1544"⟩, ⟨17, "DU/2018/1629"⟩, ⟨17, "DU/2018/1669"⟩, ⟨17, "DU/2006/1410"⟩, ⟨20, "DU/2013/628"⟩, ⟨23, "DU/2018/730"⟩, ⟨23, "DU/2018/912"⟩, ⟨23, "DU/2014/1822"⟩, ⟨29, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2067"⟩, ⟨16, "DU/2018/2216"⟩, ⟨17, "DU/2017/2195"⟩, ⟨20, "DU/2018/1834"⟩, ⟨23, "DU/2018/481"⟩, ⟨29, "DU/2018/917"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_15
