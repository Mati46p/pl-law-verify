import PlLaw.Ext

/-! DU/2004/871: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_871
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/133" => .uchylony
  | "DU/2022/1581" => .uchylony
  | "DU/2023/1028" => .uchylony
  | "DU/2023/1278" => .uchylony
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1610" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1933" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/2488" => .uchylony
  | "DU/2023/614" => .obowiazujacy
  | "DU/2023/646" => .uchylony
  | "DU/2023/656" => .uchylony
  | "DU/2023/681" => .uchylony
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/930" => .uchylony
  | "DU/2024/30" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1723"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/871"⟩, ⟨1, "DU/2023/1723"⟩, ⟨10, "DU/2023/825"⟩, ⟨10, "DU/2023/1723"⟩, ⟨10, "DU/2005/1538"⟩, ⟨11, "DU/2023/825"⟩, ⟨11, "DU/2023/1723"⟩, ⟨11, "DU/2004/1546"⟩, ⟨12, "DU/2023/1394"⟩, ⟨12, "DU/2023/1407"⟩, ⟨12, "DU/2023/1723"⟩, ⟨12, "DU/2023/1843"⟩, ⟨12, "DU/1997/939"⟩, ⟨12, "DU/2012/855"⟩, ⟨13, "DU/2023/1672"⟩, ⟨13, "DU/1997/934"⟩, ⟨14, "DU/2023/1723"⟩, ⟨14, "DU/2001/1351"⟩, ⟨15, "DU/2011/1175"⟩, ⟨16, "DU/2023/614"⟩, ⟨16, "DU/2023/825"⟩, ⟨16, "DU/2023/1723"⟩, ⟨16, "DU/2023/1843"⟩, ⟨16, "DU/2015/1844"⟩, ⟨23, "DU/2023/1285"⟩, ⟨23, "DU/2023/1394"⟩, ⟨23, "DU/2023/1723"⟩, ⟨23, "DU/2011/715"⟩, ⟨24, "DU/2011/715"⟩, ⟨27, "DU/2005/1538"⟩, ⟨28, "DU/1997/939"⟩, ⟨61, "DU/2023/1615"⟩, ⟨61, "DU/2023/1890"⟩, ⟨61, "DU/2023/1933"⟩, ⟨61, "DU/1964/93"⟩, ⟨80, "DU/2004/1546"⟩, ⟨86, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/133"⟩, ⟨10, "DU/2023/646"⟩, ⟨10, "DU/2023/1941"⟩, ⟨11, "DU/2023/681"⟩, ⟨11, "DU/2023/1941"⟩, ⟨12, "DU/2023/2488"⟩, ⟨12, "DU/2023/1278"⟩, ⟨13, "DU/2023/930"⟩, ⟨13, "DU/2023/1941"⟩, ⟨14, "DU/2022/1581"⟩, ⟨15, "DU/2024/30"⟩, ⟨16, "DU/2023/656"⟩, ⟨16, "DU/2023/1941"⟩, ⟨23, "DU/2023/1028"⟩, ⟨61, "DU/2023/1610"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_871
