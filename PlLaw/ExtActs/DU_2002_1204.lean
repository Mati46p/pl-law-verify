import PlLaw.Ext

/-! DU/2002/1204: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1204
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2021/386" => .uchylony
  | "DU/2022/1233" => .uchylony
  | "DU/2022/1722" => .obowiazujacy
  | "DU/2022/2509" => .uchylony
  | "DU/2023/1170" => .obowiazujacy
  | "DU/2023/227" => .uchylony
  | "DU/2024/1034" => .uchylony
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1254" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/236" => .uchylony
  | "DU/2024/34" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/838" => .uchylony
  | "DU/2024/96" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/1204"⟩, ⟨1, "DU/2024/1222"⟩, ⟨10, "DU/2024/731"⟩, ⟨10, "DU/2024/834"⟩, ⟨11, "DU/2024/1221"⟩, ⟨13, "DU/2024/1221"⟩, ⟨19, "DU/2022/1722"⟩, ⟨19, "DU/2024/96"⟩, ⟨19, "DU/2024/1222"⟩, ⟨19, "DU/1993/34"⟩, ⟨28, "DU/2024/1222"⟩, ⟨28, "DU/2024/1254"⟩, ⟨28, "DU/2023/1170"⟩, ⟨28, "DU/1994/83"⟩, ⟨28, "DU/2001/1402"⟩, ⟨28, "DU/2001/508"⟩, ⟨30, "DU/2015/1844"⟩, ⟨31, "DU/2004/1546"⟩, ⟨64, "DU/2024/1222"⟩, ⟨64, "DU/2018/646"⟩, ⟨100, "DU/2024/1473"⟩, ⟨106, "DU/1964/93"⟩, ⟨113, "DU/2024/1221"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/344"⟩, ⟨10, "DU/2024/34"⟩, ⟨10, "DU/2004/1800"⟩, ⟨12, "DU/2004/1800"⟩, ⟨28, "DU/2022/2509"⟩, ⟨28, "DU/2021/386"⟩, ⟨30, "DU/2024/838"⟩, ⟨31, "DU/2024/1034"⟩, ⟨64, "DU/2024/236"⟩, ⟨99, "DU/2022/1233"⟩, ⟨100, "DU/2023/227"⟩, ⟨109, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1204
