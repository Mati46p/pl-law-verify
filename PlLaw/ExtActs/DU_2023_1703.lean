import PlLaw.Ext

/-! DU/2023/1703: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1703
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/122" => .uchylony
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2023/773" => .uchylony
  | "DU/2024/1061" => .uchylony
  | "DU/2024/1077" => .uchylony
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1237" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1513" => .obowiazujacy
  | "DU/2024/1530" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1631" => .uchylony
  | "DU/2024/1674" => .obowiazujacy
  | "DU/2024/236" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/722" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1703"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2023/1703"⟩, ⟨3, "DU/2024/1222"⟩, ⟨13, "DU/2024/1222"⟩, ⟨13, "DU/2018/1560"⟩, ⟨17, "DU/2024/1221"⟩, ⟨21, "DU/2024/1221"⟩, ⟨23, "DU/2018/1560"⟩, ⟨25, "DU/2024/1221"⟩, ⟨26, "DU/2024/1221"⟩, ⟨27, "DU/2024/1221"⟩, ⟨28, "DU/2024/1221"⟩, ⟨29, "DU/2024/1221"⟩, ⟨31, "DU/2024/1221"⟩, ⟨32, "DU/2024/1221"⟩, ⟨33, "DU/2024/1221"⟩, ⟨53, "DU/2018/1560"⟩, ⟨82, "DU/1960/168"⟩, ⟨112, "DU/2024/1222"⟩, ⟨112, "DU/1995/439"⟩, ⟨114, "DU/2024/1222"⟩, ⟨114, "DU/2018/646"⟩, ⟨117, "DU/2024/1237"⟩, ⟨117, "DU/1964/93"⟩, ⟨143, "DU/1960/168"⟩, ⟨156, "DU/2024/1221"⟩, ⟨177, "DU/2024/834"⟩, ⟨177, "DU/2024/1222"⟩, ⟨177, "DU/2024/1473"⟩, ⟨177, "DU/2024/1572"⟩, ⟨177, "DU/2024/1221"⟩, ⟨187, "DU/2024/722"⟩, ⟨187, "DU/2005/1538"⟩, ⟨205, "DU/2024/1221"⟩, ⟨222, "DU/2024/1221"⟩, ⟨256, "DU/1960/168"⟩, ⟨260, "DU/2024/1221"⟩, ⟨261, "DU/2024/1513"⟩, ⟨261, "DU/2002/1204"⟩, ⟨268, "DU/1960/168"⟩, ⟨277, "DU/2024/1221"⟩, ⟨281, "DU/2024/1221"⟩, ⟨308, "DU/2024/1221"⟩, ⟨312, "DU/2024/1674"⟩, ⟨312, "DU/1998/1118"⟩, ⟨313, "DU/1998/1118"⟩, ⟨364, "DU/1995/439"⟩, ⟨367, "DU/2024/1572"⟩, ⟨367, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2024/1077"⟩, ⟨82, "DU/2024/572"⟩, ⟨112, "DU/2023/773"⟩, ⟨114, "DU/2024/236"⟩, ⟨117, "DU/2024/1061"⟩, ⟨177, "DU/2023/122"⟩, ⟨312, "DU/2024/1631"⟩, ⟨367, "DU/2024/1530"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1703
