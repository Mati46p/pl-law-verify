import PlLaw.Ext

/-! DU/2005/1493: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1493
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2023/1266" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/2119" => .uchylony
  | "DU/2023/2151" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1228" => .obowiazujacy
  | "DU/2024/1248" => .obowiazujacy
  | "DU/2024/1283" => .uchylony
  | "DU/2024/145" => .uchylony
  | "DU/2024/1491" => .uchylony
  | "DU/2024/1513" => .obowiazujacy
  | "DU/2024/1534" => .uchylony
  | "DU/2024/17" => .uchylony
  | "DU/2024/177" => .uchylony
  | "DU/2024/424" => .uchylony
  | "DU/2024/485" => .obowiazujacy
  | "DU/2024/572" => .uchylony
  | "DU/2024/742" => .obowiazujacy
  | "DU/2024/743" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2005/1493"⟩, ⟨1, "DU/2024/834"⟩, ⟨59, "DU/2023/2151"⟩, ⟨59, "DU/2004/593"⟩, ⟨59, "DU/1982/230"⟩, ⟨93, "DU/2004/593"⟩, ⟨111, "DU/2003/873"⟩, ⟨132, "DU/2024/1513"⟩, ⟨132, "DU/2002/1204"⟩, ⟨136, "DU/2002/1204"⟩, ⟨137, "DU/1960/168"⟩, ⟨143, "DU/2019/1818"⟩, ⟨177, "DU/1971/114"⟩, ⟨189, "DU/1971/114"⟩, ⟨203, "DU/1971/114"⟩, ⟨208, "DU/2002/1204"⟩, ⟨210, "DU/1960/168"⟩, ⟨255, "DU/2019/1818"⟩, ⟨274, "DU/1960/168"⟩, ⟨282, "DU/2024/485"⟩, ⟨282, "DU/1999/549"⟩, ⟨331, "DU/1964/296"⟩, ⟨337, "DU/1990/179"⟩, ⟨338, "DU/2023/1860"⟩, ⟨338, "DU/2024/1222"⟩, ⟨338, "DU/2024/1248"⟩, ⟨338, "DU/2001/1353"⟩, ⟨354, "DU/1990/179"⟩, ⟨359, "DU/2024/1228"⟩, ⟨359, "DU/1997/553"⟩, ⟨360, "DU/2024/742"⟩, ⟨360, "DU/2024/743"⟩, ⟨360, "DU/2024/858"⟩, ⟨360, "DU/2011/887"⟩, ⟨361, "DU/1964/296"⟩, ⟨365, "DU/1997/553"⟩, ⟨366, "DU/1997/553"⟩, ⟨376, "DU/2015/1255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/424"⟩, ⟨59, "DU/2024/1283"⟩, ⟨111, "DU/2024/1491"⟩, ⟨137, "DU/2024/572"⟩, ⟨177, "DU/2023/2119"⟩, ⟨331, "DU/2023/1550"⟩, ⟨337, "DU/2024/145"⟩, ⟨338, "DU/2023/1266"⟩, ⟨359, "DU/2024/17"⟩, ⟨360, "DU/2024/177"⟩, ⟨376, "DU/2024/1534"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1493
