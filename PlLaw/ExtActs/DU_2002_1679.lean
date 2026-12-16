import PlLaw.Ext

/-! DU/2002/1679: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1679
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2023/1110" => .uchylony
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2024/1061" => .uchylony
  | "DU/2024/1237" => .obowiazujacy
  | "DU/2024/1283" => .uchylony
  | "DU/2024/1544" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/977" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1667"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/1679"⟩, ⟨1, "DU/2023/1667"⟩, ⟨3, "DU/2015/1240"⟩, ⟨5, "DU/2024/1237"⟩, ⟨5, "DU/1964/93"⟩, ⟨38, "DU/2015/1240"⟩, ⟨72, "DU/1964/93"⟩, ⟨79, "DU/1964/93"⟩, ⟨82, "DU/2003/1608"⟩, ⟨87, "DU/1964/93"⟩, ⟨88, "DU/2024/1572"⟩, ⟨88, "DU/2004/593"⟩, ⟨103, "DU/2024/1544"⟩, ⟨103, "DU/2001/1148"⟩, ⟨105, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2207"⟩, ⟨3, "DU/2018/2232"⟩, ⟨5, "DU/2024/1061"⟩, ⟨82, "DU/2023/1110"⟩, ⟨88, "DU/2024/1283"⟩, ⟨103, "DU/2024/977"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1679
