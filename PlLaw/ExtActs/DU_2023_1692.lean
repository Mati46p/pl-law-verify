import PlLaw.Ext

/-! DU/2023/1692: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1692
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/418" => .uchylony
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2016/2135" => .uchylony
  | "DU/2021/97" => .obowiazujacy
  | "DU/2022/1467" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1555" => .uchylony
  | "DU/2022/1873" => .uchylony
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2436" => .obowiazujacy
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/127" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/151" => .uchylony
  | "DU/2023/1545" => .uchylony
  | "DU/2023/1606" => .obowiazujacy
  | "DU/2023/1675" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2023/650" => .obowiazujacy
  | "DU/2023/739" => .obowiazujacy
  | "DU/2023/818" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/991" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2022/2600"⟩, ⟨3, "DU/2023/818"⟩, ⟨3, "DU/2023/1606"⟩, ⟨3, "DU/1997/557"⟩, ⟨7, "DU/2023/1675"⟩, ⟨7, "DU/2011/654"⟩, ⟨9, "DU/2023/1234"⟩, ⟨9, "DU/2021/97"⟩, ⟨10, "DU/2011/654"⟩, ⟨11, "DU/2011/654"⟩, ⟨12, "DU/2004/2135"⟩, ⟨13, "DU/2011/654"⟩, ⟨23, "DU/2022/2280"⟩, ⟨23, "DU/2022/2705"⟩, ⟨23, "DU/2023/650"⟩, ⟨23, "DU/2023/1234"⟩, ⟨23, "DU/2011/657"⟩, ⟨161, "DU/2011/654"⟩, ⟨178, "DU/2011/654"⟩, ⟨233, "DU/2011/654"⟩, ⟨314, "DU/2023/1675"⟩, ⟨314, "DU/2023/1692"⟩, ⟨314, "DU/2009/417"⟩, ⟨327, "DU/2011/654"⟩, ⟨368, "DU/2022/1488"⟩, ⟨368, "DU/2022/2280"⟩, ⟨368, "DU/2022/2436"⟩, ⟨368, "DU/2023/739"⟩, ⟨368, "DU/2023/825"⟩, ⟨368, "DU/2000/1037"⟩, ⟨369, "DU/2011/654"⟩, ⟨482, "DU/1974/141"⟩, ⟨487, "DU/2004/2135"⟩, ⟨493, "DU/2023/1688"⟩, ⟨493, "DU/2005/1399"⟩, ⟨494, "DU/2023/1675"⟩, ⟨494, "DU/2009/417"⟩, ⟨495, "DU/2022/2280"⟩, ⟨495, "DU/2022/2705"⟩, ⟨495, "DU/2023/650"⟩, ⟨495, "DU/2023/1234"⟩, ⟨495, "DU/2011/657"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2023/127"⟩, ⟨7, "DU/2023/991"⟩, ⟨9, "DU/2022/1873"⟩, ⟨12, "DU/2022/2561"⟩, ⟨23, "DU/2022/1555"⟩, ⟨314, "DU/2023/1545"⟩, ⟨368, "DU/2022/1467"⟩, ⟨482, "DU/2023/1465"⟩, ⟨487, "DU/2022/2561"⟩, ⟨493, "DU/2023/151"⟩, ⟨494, "DU/2023/1545"⟩, ⟨495, "DU/2022/1555"⟩, ⟨535, "DU/2016/2135"⟩, ⟨535, "DU/2009/418"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1692
