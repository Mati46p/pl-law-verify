import PlLaw.Ext

/-! DU/2015/1087: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1087
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1087" => .obowiazujacy
  | "DU/2017/865" => .uchylony
  | "DU/2018/2190" => .uchylony
  | "DU/2019/1040" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/2086" => .uchylony
  | "DU/2019/2089" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/1087"⟩, ⟨1, "DU/2019/730"⟩, ⟨2, "DU/2019/1590"⟩, ⟨4, "DU/2019/730"⟩, ⟨5, "DU/2019/1590"⟩, ⟨34, "DU/2011/654"⟩, ⟨118, "DU/2019/2089"⟩, ⟨118, "DU/1964/59"⟩, ⟨127, "DU/1964/59"⟩, ⟨182, "DU/1964/59"⟩, ⟨231, "DU/1964/59"⟩, ⟨242, "DU/1964/59"⟩, ⟨246, "DU/1964/59"⟩, ⟨247, "DU/1964/59"⟩, ⟨268, "DU/1964/59"⟩, ⟨269, "DU/1964/59"⟩, ⟨591, "DU/2011/654"⟩, ⟨593, "DU/2011/654"⟩, ⟨635, "DU/2019/1043"⟩, ⟨635, "DU/2019/1495"⟩, ⟨635, "DU/1974/141"⟩, ⟨719, "DU/2011/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/865"⟩, ⟨34, "DU/2018/2190"⟩, ⟨118, "DU/2019/2086"⟩, ⟨635, "DU/2019/1040"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1087
