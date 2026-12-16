import PlLaw.Ext

/-! DU/2017/718: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_718
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1945/279" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1459" => .obowiazujacy
  | "DU/2011/173" => .obowiazujacy
  | "DU/2016/1169" => .uchylony
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/922" => .uchylony
  | "DU/2017/718" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/2267" => .uchylony
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1158" => .uchylony
  | "DU/2019/1314" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1781" => .obowiazujacy
  | "DU/2019/2204" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1444" => .uchylony
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1637" => .uchylony
  | "DU/2020/1709" => .obowiazujacy
  | "DU/2020/1740" => .uchylony
  | "DU/2020/1990" => .uchylony
  | "DU/2020/2207" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/112" => .uchylony
  | "DU/2021/178" => .uchylony
  | "DU/2021/187" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/291" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | "DU/2021/41" => .obowiazujacy
  | "DU/2021/425" => .uchylony
  | "DU/2021/534" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/1709"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2017/718"⟩, ⟨1, "DU/2020/1709"⟩, ⟨8, "DU/1945/279"⟩, ⟨14, "DU/2021/11"⟩, ⟨14, "DU/2021/234"⟩, ⟨14, "DU/1997/741"⟩, ⟨30, "DU/1996/492"⟩, ⟨39, "DU/2002/1679"⟩, ⟨40, "DU/1981/101"⟩, ⟨57, "DU/2021/353"⟩, ⟨57, "DU/1998/1118"⟩, ⟨71, "DU/1960/168"⟩, ⟨78, "DU/2020/2320"⟩, ⟨78, "DU/1997/769"⟩, ⟨79, "DU/2021/187"⟩, ⟨79, "DU/2000/580"⟩, ⟨80, "DU/1982/147"⟩, ⟨85, "DU/1997/555"⟩, ⟨91, "DU/2016/177"⟩, ⟨108, "DU/1960/168"⟩, ⟨113, "DU/2018/138"⟩, ⟨113, "DU/2018/723"⟩, ⟨130, "DU/2020/1517"⟩, ⟨130, "DU/1997/553"⟩, ⟨134, "DU/1960/168"⟩, ⟨139, "DU/2020/1492"⟩, ⟨139, "DU/2020/2320"⟩, ⟨139, "DU/2021/11"⟩, ⟨139, "DU/2021/41"⟩, ⟨139, "DU/1966/151"⟩, ⟨142, "DU/1982/147"⟩, ⟨170, "DU/1997/741"⟩, ⟨182, "DU/1960/168"⟩, ⟨187, "DU/2005/1459"⟩, ⟨216, "DU/2020/2320"⟩, ⟨216, "DU/1964/93"⟩, ⟨217, "DU/1966/151"⟩, ⟨221, "DU/1960/168"⟩, ⟨238, "DU/1996/561"⟩, ⟨246, "DU/1960/168"⟩, ⟨247, "DU/1960/168"⟩, ⟨248, "DU/1960/168"⟩, ⟨249, "DU/1960/168"⟩, ⟨266, "DU/1960/168"⟩, ⟨268, "DU/1966/151"⟩, ⟨269, "DU/2019/1781"⟩, ⟨269, "DU/2018/1000"⟩, ⟨271, "DU/1966/151"⟩, ⟨277, "DU/1964/296"⟩, ⟨282, "DU/1982/147"⟩, ⟨295, "DU/2001/733"⟩, ⟨296, "DU/1997/741"⟩, ⟨297, "DU/1997/741"⟩, ⟨300, "DU/1997/741"⟩, ⟨302, "DU/1966/151"⟩, ⟨310, "DU/2011/173"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2267"⟩, ⟨8, "DU/1985/99"⟩, ⟨14, "DU/2020/1990"⟩, ⟨30, "DU/2021/178"⟩, ⟨39, "DU/2020/2207"⟩, ⟨40, "DU/2020/1637"⟩, ⟨57, "DU/2021/291"⟩, ⟨78, "DU/2021/112"⟩, ⟨79, "DU/2019/1158"⟩, ⟨80, "DU/2019/2204"⟩, ⟨85, "DU/2021/534"⟩, ⟨113, "DU/2016/922"⟩, ⟨113, "DU/1997/883"⟩, ⟨130, "DU/2020/1444"⟩, ⟨139, "DU/2020/1427"⟩, ⟨187, "DU/2019/1314"⟩, ⟨216, "DU/2020/1740"⟩, ⟨238, "DU/2021/425"⟩, ⟨310, "DU/2016/1169"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_718
