import PlLaw.Ext

/-! DU/2004/622: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_622
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1965/232" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/98" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/623" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1591" => .obowiazujacy
  | "DU/2023/1590" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2488" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/334" => .uchylony
  | "DU/2023/615" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1251" => .obowiazujacy
  | "DU/2024/30" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/838" => .uchylony
  | "DU/2024/852" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1598"⟩, ⟨0, "DU/2024/852"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/622"⟩, ⟨1, "DU/2023/1598"⟩, ⟨1, "DU/2024/852"⟩, ⟨42, "DU/2024/1222"⟩, ⟨42, "DU/2005/565"⟩, ⟨45, "DU/2023/2760"⟩, ⟨45, "DU/2024/879"⟩, ⟨45, "DU/1997/926"⟩, ⟨137, "DU/1964/296"⟩, ⟨142, "DU/2019/1591"⟩, ⟨142, "DU/2017/1086"⟩, ⟨152, "DU/2023/2760"⟩, ⟨152, "DU/2024/858"⟩, ⟨152, "DU/2024/859"⟩, ⟨152, "DU/2024/1222"⟩, ⟨152, "DU/1966/151"⟩, ⟨184, "DU/1965/232"⟩, ⟨184, "DU/1982/98"⟩, ⟨189, "DU/2024/1251"⟩, ⟨189, "DU/1997/602"⟩, ⟨216, "DU/2024/879"⟩, ⟨216, "DU/1997/939"⟩, ⟨216, "DU/2015/1844"⟩, ⟨246, "DU/2012/1529"⟩, ⟨248, "DU/2024/731"⟩, ⟨248, "DU/2024/1222"⟩, ⟨248, "DU/2011/1175"⟩, ⟨251, "DU/2011/1175"⟩, ⟨265, "DU/1997/926"⟩, ⟨291, "DU/1997/926"⟩, ⟨306, "DU/1997/926"⟩, ⟨315, "DU/1997/926"⟩, ⟨353, "DU/1997/926"⟩, ⟨357, "DU/1997/926"⟩, ⟨358, "DU/1997/926"⟩, ⟨359, "DU/1997/926"⟩, ⟨362, "DU/1997/926"⟩, ⟨371, "DU/2016/1947"⟩, ⟨374, "DU/1997/926"⟩, ⟨392, "DU/2016/65"⟩, ⟨433, "DU/2018/1668"⟩, ⟨477, "DU/1997/926"⟩, ⟨521, "DU/1997/926"⟩, ⟨523, "DU/2004/623"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1590"⟩, ⟨12, "DU/1997/117"⟩, ⟨13, "DU/1997/117"⟩, ⟨14, "DU/1997/117"⟩, ⟨17, "DU/1997/117"⟩, ⟨25, "DU/1997/117"⟩, ⟨30, "DU/1997/117"⟩, ⟨33, "DU/1997/117"⟩, ⟨42, "DU/2024/307"⟩, ⟨45, "DU/2023/2383"⟩, ⟨51, "DU/1997/117"⟩, ⟨59, "DU/1997/117"⟩, ⟨69, "DU/1997/117"⟩, ⟨119, "DU/1997/117"⟩, ⟨127, "DU/1997/117"⟩, ⟨136, "DU/1997/117"⟩, ⟨143, "DU/1997/117"⟩, ⟨149, "DU/1997/117"⟩, ⟨152, "DU/2023/2505"⟩, ⟨161, "DU/1997/117"⟩, ⟨169, "DU/1997/117"⟩, ⟨176, "DU/1997/117"⟩, ⟨202, "DU/1997/117"⟩, ⟨216, "DU/2023/2488"⟩, ⟨216, "DU/2024/838"⟩, ⟨234, "DU/1997/117"⟩, ⟨240, "DU/1997/117"⟩, ⟨243, "DU/1997/117"⟩, ⟨248, "DU/2024/30"⟩, ⟨260, "DU/1997/117"⟩, ⟨261, "DU/1997/117"⟩, ⟨262, "DU/1997/117"⟩, ⟨283, "DU/1997/117"⟩, ⟨285, "DU/1997/117"⟩, ⟨291, "DU/1997/117"⟩, ⟨306, "DU/1997/117"⟩, ⟨307, "DU/1997/117"⟩, ⟨340, "DU/1997/117"⟩, ⟨371, "DU/2023/615"⟩, ⟨392, "DU/2023/334"⟩, ⟨433, "DU/2023/742"⟩, ⟨508, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_622
