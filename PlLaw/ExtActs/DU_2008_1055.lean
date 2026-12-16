import PlLaw.Ext

/-! DU/2008/1055: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1055
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/24" => .obowiazujacy
  | "DU/1984/318" => .obowiazujacy
  | "DU/1984/320" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2005/1016" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2016/2029" => .obowiazujacy
  | "DU/2016/869" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/142" => .obowiazujacy
  | "DU/2018/1914" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2021/1995" => .uchylony
  | "DU/2021/234" => .obowiazujacy
  | "DU/2023/122" => .uchylony
  | "DU/2023/1433" => .uchylony
  | "DU/2023/1489" => .obowiazujacy
  | "DU/2023/1666" => .uchylony
  | "DU/2023/1675" => .obowiazujacy
  | "DU/2023/190" => .uchylony
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2023/991" => .uchylony
  | "DU/2024/17" => .uchylony
  | "DU/2024/182" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/92" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1489"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2008/1055"⟩, ⟨1, "DU/2023/1489"⟩, ⟨5, "DU/1984/318"⟩, ⟨5, "DU/1984/319"⟩, ⟨5, "DU/2005/1016"⟩, ⟨5, "DU/2016/869"⟩, ⟨5, "DU/2016/2029"⟩, ⟨5, "DU/2017/142"⟩, ⟨5, "DU/1984/320"⟩, ⟨5, "DU/1984/321"⟩, ⟨5, "DU/1986/177"⟩, ⟨12, "DU/2021/234"⟩, ⟨58, "DU/1997/740"⟩, ⟨213, "DU/2009/206"⟩, ⟨235, "DU/2009/206"⟩, ⟨246, "DU/2009/206"⟩, ⟨271, "DU/2016/904"⟩, ⟨272, "DU/2007/590"⟩, ⟨292, "DU/2002/1204"⟩, ⟨294, "DU/2002/1204"⟩, ⟨297, "DU/2002/1204"⟩, ⟨300, "DU/2002/1204"⟩, ⟨301, "DU/1997/553"⟩, ⟨323, "DU/2016/904"⟩, ⟨331, "DU/2018/1914"⟩, ⟨331, "DU/1984/24"⟩, ⟨335, "DU/2023/1675"⟩, ⟨335, "DU/2023/1972"⟩, ⟨335, "DU/2011/654"⟩, ⟨404, "DU/1997/740"⟩, ⟨410, "DU/1997/740"⟩, ⟨411, "DU/1997/740"⟩, ⟨416, "DU/1997/740"⟩, ⟨418, "DU/1997/740"⟩, ⟨421, "DU/1997/740"⟩, ⟨422, "DU/2018/646"⟩, ⟨437, "DU/2023/2005"⟩, ⟨437, "DU/2011/1368"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1433"⟩, ⟨12, "DU/2024/182"⟩, ⟨58, "DU/2021/1995"⟩, ⟨213, "DU/2023/190"⟩, ⟨271, "DU/2024/92"⟩, ⟨272, "DU/2023/122"⟩, ⟨292, "DU/2020/344"⟩, ⟨301, "DU/2024/17"⟩, ⟨335, "DU/2023/991"⟩, ⟨422, "DU/2024/236"⟩, ⟨437, "DU/2023/1666"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1055
