import PlLaw.Ext

/-! DU/2023/1872: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1872
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2022/1623" => .uchylony
  | "DU/2022/2061" => .uchylony
  | "DU/2022/2305" => .uchylony
  | "DU/2022/2528" => .uchylony
  | "DU/2022/2561" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1006" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1312" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1560" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1641" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/1834" => .obowiazujacy
  | "DU/2023/342" => .uchylony
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/497" => .obowiazujacy
  | "DU/2023/622" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1463"⟩, ⟨0, "DU/2015/1322"⟩, ⟨37, "DU/2023/347"⟩, ⟨37, "DU/2023/658"⟩, ⟨37, "DU/2023/1429"⟩, ⟨37, "DU/2023/1834"⟩, ⟨37, "DU/1994/36"⟩, ⟨40, "DU/1995/433"⟩, ⟨66, "DU/2004/2135"⟩, ⟨69, "DU/2023/497"⟩, ⟨69, "DU/2023/1195"⟩, ⟨69, "DU/2006/1592"⟩, ⟨70, "DU/2023/1273"⟩, ⟨70, "DU/2023/1407"⟩, ⟨70, "DU/2023/1429"⟩, ⟨70, "DU/2023/1641"⟩, ⟨70, "DU/2023/1693"⟩, ⟨70, "DU/2009/1240"⟩, ⟨73, "DU/2023/1123"⟩, ⟨73, "DU/2023/1234"⟩, ⟨73, "DU/2023/1312"⟩, ⟨73, "DU/2023/1560"⟩, ⟨73, "DU/2011/151"⟩, ⟨85, "DU/2023/1088"⟩, ⟨85, "DU/2023/1234"⟩, ⟨85, "DU/2023/1672"⟩, ⟨85, "DU/2018/1668"⟩, ⟨86, "DU/2019/53"⟩, ⟨89, "DU/2023/347"⟩, ⟨89, "DU/2023/641"⟩, ⟨89, "DU/2023/1615"⟩, ⟨89, "DU/2023/1834"⟩, ⟨89, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2061"⟩, ⟨37, "DU/2022/2528"⟩, ⟨40, "DU/2022/1623"⟩, ⟨66, "DU/2022/2561"⟩, ⟨69, "DU/2023/342"⟩, ⟨70, "DU/2023/1270"⟩, ⟨73, "DU/2023/622"⟩, ⟨85, "DU/2023/742"⟩, ⟨86, "DU/2023/1006"⟩, ⟨89, "DU/2022/2305"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1872
