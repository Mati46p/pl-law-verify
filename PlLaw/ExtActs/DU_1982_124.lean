import PlLaw.Ext

/-! DU/1982/124: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_124
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1963/309" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1967/55" => .uchylony
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/823" => .obowiazujacy
  | "DU/2021/945" => .uchylony
  | "DU/2022/1184" => .uchylony
  | "DU/2022/1268" => .obowiazujacy
  | "DU/2022/902" => .obowiazujacy
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2024/1045" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1320" => .uchylony
  | "DU/2024/273" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/334" => .obowiazujacy
  | "DU/2024/499" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | "DU/2024/928" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1982/124"⟩, ⟨1, "DU/2022/1268"⟩, ⟨2, "DU/2023/1860"⟩, ⟨3, "DU/2023/1860"⟩, ⟨18, "DU/2024/928"⟩, ⟨18, "DU/2015/1255"⟩, ⟨29, "DU/2020/823"⟩, ⟨29, "DU/2002/1069"⟩, ⟨30, "DU/2002/1069"⟩, ⟨31, "DU/2002/1069"⟩, ⟨56, "DU/2023/2760"⟩, ⟨56, "DU/2024/879"⟩, ⟨56, "DU/1997/926"⟩, ⟨186, "DU/2020/2320"⟩, ⟨189, "DU/2024/334"⟩, ⟨189, "DU/2001/1070"⟩, ⟨237, "DU/2002/1069"⟩, ⟨304, "DU/2015/1255"⟩, ⟨312, "DU/2024/1222"⟩, ⟨312, "DU/2005/565"⟩, ⟨351, "DU/2024/499"⟩, ⟨351, "DU/1982/145"⟩, ⟨355, "DU/1982/145"⟩, ⟨362, "DU/1982/145"⟩, ⟨378, "DU/2024/834"⟩, ⟨378, "DU/2006/1592"⟩, ⟨387, "DU/1960/168"⟩, ⟨412, "DU/2002/1069"⟩, ⟨457, "DU/2022/902"⟩, ⟨457, "DU/2001/1198"⟩, ⟨462, "DU/2019/2019"⟩, ⟨487, "DU/1960/168"⟩, ⟨496, "DU/2023/1667"⟩, ⟨496, "DU/2002/1679"⟩, ⟨565, "DU/1960/168"⟩, ⟨603, "DU/2019/2019"⟩, ⟨647, "DU/1982/145"⟩, ⟨723, "DU/1960/168"⟩, ⟨880, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1184"⟩, ⟨18, "DU/2021/945"⟩, ⟨56, "DU/2023/2383"⟩, ⟨186, "DU/2024/1045"⟩, ⟨312, "DU/2024/307"⟩, ⟨378, "DU/2024/273"⟩, ⟨462, "DU/2024/1320"⟩, ⟨496, "DU/2020/2207"⟩, ⟨908, "DU/1963/309"⟩, ⟨908, "DU/1967/55"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_124
