import PlLaw.Ext

/-! DU/2005/1537: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1537
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1108" => .uchylony
  | "DU/2005/1199" => .obowiazujacy
  | "DU/2005/1362" => .uchylony
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/937" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1413" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/188" => .uchylony
  | "DU/2023/2488" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2024/1034" => .uchylony
  | "DU/2024/1045" => .uchylony
  | "DU/2024/1061" => .uchylony
  | "DU/2024/135" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/34" => .uchylony
  | "DU/2024/37" => .uchylony
  | "DU/2024/487" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/583" => .uchylony
  | "DU/2024/585" => .obowiazujacy
  | "DU/2024/620" => .uchylony
  | "DU/2024/722" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | "DU/2024/910" => .uchylony
  | "DU/2024/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1723"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2005/1537"⟩, ⟨1, "DU/2023/1723"⟩, ⟨5, "DU/2024/722"⟩, ⟨5, "DU/2005/1538"⟩, ⟨6, "DU/2005/1539"⟩, ⟨7, "DU/2004/1546"⟩, ⟨8, "DU/2000/1099"⟩, ⟨9, "DU/2022/1488"⟩, ⟨10, "DU/2020/1413"⟩, ⟨41, "DU/2024/585"⟩, ⟨41, "DU/2001/1351"⟩, ⟨42, "DU/2024/879"⟩, ⟨42, "DU/1997/939"⟩, ⟨127, "DU/2006/1119"⟩, ⟨128, "DU/1964/93"⟩, ⟨139, "DU/1997/939"⟩, ⟨178, "DU/1964/296"⟩, ⟨235, "DU/2016/996"⟩, ⟨247, "DU/1960/168"⟩, ⟨269, "DU/1960/168"⟩, ⟨331, "DU/1997/939"⟩, ⟨349, "DU/1960/168"⟩, ⟨377, "DU/1960/168"⟩, ⟨380, "DU/2020/2320"⟩, ⟨380, "DU/2002/1204"⟩, ⟨381, "DU/2002/1204"⟩, ⟨407, "DU/2023/2760"⟩, ⟨407, "DU/2024/858"⟩, ⟨407, "DU/2024/859"⟩, ⟨407, "DU/1966/151"⟩, ⟨428, "DU/2002/1204"⟩, ⟨451, "DU/2024/467"⟩, ⟨451, "DU/2012/1529"⟩, ⟨451, "DU/2020/2320"⟩, ⟨466, "DU/2012/1529"⟩, ⟨486, "DU/2006/1119"⟩, ⟨487, "DU/2006/1119"⟩, ⟨493, "DU/2024/731"⟩, ⟨493, "DU/2024/834"⟩, ⟨511, "DU/2018/646"⟩, ⟨520, "DU/2005/565"⟩, ⟨527, "DU/1997/555"⟩, ⟨528, "DU/1964/93"⟩, ⟨556, "DU/2005/1199"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/188"⟩, ⟨6, "DU/2024/620"⟩, ⟨7, "DU/2024/1034"⟩, ⟨8, "DU/2024/910"⟩, ⟨9, "DU/2024/984"⟩, ⟨42, "DU/2023/2488"⟩, ⟨127, "DU/2024/135"⟩, ⟨128, "DU/2024/1061"⟩, ⟨139, "DU/2024/583"⟩, ⟨178, "DU/2023/1550"⟩, ⟨235, "DU/2024/487"⟩, ⟨247, "DU/2024/572"⟩, ⟨380, "DU/2024/1045"⟩, ⟨380, "DU/2020/344"⟩, ⟨407, "DU/2023/2505"⟩, ⟨451, "DU/2023/1640"⟩, ⟨493, "DU/2024/34"⟩, ⟨493, "DU/2004/1800"⟩, ⟨511, "DU/2024/236"⟩, ⟨520, "DU/2024/307"⟩, ⟨527, "DU/2024/37"⟩, ⟨556, "DU/2005/937"⟩, ⟨556, "DU/2005/1108"⟩, ⟨556, "DU/2005/1362"⟩, ⟨556, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1537
