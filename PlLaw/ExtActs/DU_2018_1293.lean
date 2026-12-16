import PlLaw.Ext

/-! DU/2018/1293: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1293
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/1293" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/224" => .uchylony
  | "DU/2020/2261" => .obowiazujacy
  | "DU/2022/2509" => .uchylony
  | "DU/2023/120" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/2207" => .uchylony
  | "DU/2023/227" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2759" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2024/1035" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1254" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1513" => .obowiazujacy
  | "DU/2024/1568" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/619" => .obowiazujacy
  | "DU/2024/87" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1254"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2018/1293"⟩, ⟨1, "DU/2024/1254"⟩, ⟨13, "DU/2020/2261"⟩, ⟨13, "DU/1989/104"⟩, ⟨21, "DU/2024/1222"⟩, ⟨21, "DU/2024/1254"⟩, ⟨21, "DU/1994/83"⟩, ⟨34, "DU/2024/1222"⟩, ⟨34, "DU/2024/1513"⟩, ⟨34, "DU/2014/827"⟩, ⟨34, "DU/2002/1204"⟩, ⟨239, "DU/2023/295"⟩, ⟨239, "DU/2023/1598"⟩, ⟨239, "DU/2024/619"⟩, ⟨239, "DU/1994/591"⟩, ⟨291, "DU/1991/493"⟩, ⟨372, "DU/1960/168"⟩, ⟨373, "DU/1964/296"⟩, ⟨430, "DU/1960/168"⟩, ⟨477, "DU/1991/493"⟩, ⟨485, "DU/1960/168"⟩, ⟨545, "DU/1964/296"⟩, ⟨554, "DU/2017/1089"⟩, ⟨558, "DU/1994/591"⟩, ⟨591, "DU/2011/1092"⟩, ⟨608, "DU/2024/1473"⟩, ⟨608, "DU/2009/1540"⟩, ⟨609, "DU/1966/151"⟩, ⟨610, "DU/1960/168"⟩, ⟨631, "DU/1964/296"⟩, ⟨640, "DU/2024/1222"⟩, ⟨640, "DU/2018/646"⟩, ⟨665, "DU/2018/1293"⟩, ⟨689, "DU/2018/646"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/2207"⟩, ⟨21, "DU/2022/2509"⟩, ⟨34, "DU/2023/2759"⟩, ⟨239, "DU/2023/120"⟩, ⟨291, "DU/2024/87"⟩, ⟨372, "DU/2024/572"⟩, ⟨373, "DU/2024/1568"⟩, ⟨554, "DU/2024/1035"⟩, ⟨591, "DU/2020/224"⟩, ⟨608, "DU/2023/227"⟩, ⟨609, "DU/2023/2505"⟩, ⟨640, "DU/2024/236"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1293
