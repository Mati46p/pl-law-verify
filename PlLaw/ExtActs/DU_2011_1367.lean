import PlLaw.Ext

/-! DU/2011/1367: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1367
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1984/320" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2004/962" => .uchylony
  | "DU/2005/1184" => .obowiazujacy
  | "DU/2005/757" => .obowiazujacy
  | "DU/2006/1834" => .obowiazujacy
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/674" => .obowiazujacy
  | "DU/2010/1537" => .obowiazujacy
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/622" => .obowiazujacy
  | "DU/2011/804" => .uchylony
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/869" => .obowiazujacy
  | "DU/2017/142" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1854" => .uchylony
  | "DU/2022/2147" => .uchylony
  | "DU/2022/2201" => .uchylony
  | "DU/2022/2464" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2024/236" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1123"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/1367"⟩, ⟨1, "DU/2023/1123"⟩, ⟨5, "DU/2023/891"⟩, ⟨6, "DU/2007/674"⟩, ⟨6, "DU/2007/675"⟩, ⟨6, "DU/2009/1318"⟩, ⟨6, "DU/2011/805"⟩, ⟨6, "DU/2015/1726"⟩, ⟨7, "DU/2010/1537"⟩, ⟨7, "DU/2010/1538"⟩, ⟨16, "DU/1997/602"⟩, ⟨31, "DU/2016/542"⟩, ⟨47, "DU/2016/869"⟩, ⟨47, "DU/2017/142"⟩, ⟨47, "DU/1984/320"⟩, ⟨47, "DU/1984/321"⟩, ⟨84, "DU/1960/168"⟩, ⟨87, "DU/1960/168"⟩, ⟨181, "DU/1997/602"⟩, ⟨187, "DU/1997/602"⟩, ⟨331, "DU/2018/646"⟩, ⟨353, "DU/2011/1367"⟩, ⟨519, "DU/2016/542"⟩, ⟨520, "DU/2016/542"⟩, ⟨521, "DU/2016/542"⟩, ⟨694, "DU/2016/542"⟩, ⟨695, "DU/2016/542"⟩, ⟨698, "DU/2023/803"⟩, ⟨698, "DU/1960/168"⟩, ⟨698, "DU/2018/646"⟩, ⟨750, "DU/2018/646"⟩, ⟨801, "DU/2001/1371"⟩, ⟨850, "DU/2023/2760"⟩, ⟨850, "DU/1997/926"⟩, ⟨856, "DU/2023/1720"⟩, ⟨856, "DU/2019/1123"⟩, ⟨882, "DU/2001/43"⟩, ⟨885, "DU/2005/1184"⟩, ⟨885, "DU/2006/1834"⟩, ⟨885, "DU/2007/1238"⟩, ⟨885, "DU/2011/622"⟩, ⟨885, "DU/2011/1016"⟩, ⟨887, "DU/2004/959"⟩, ⟨887, "DU/2005/757"⟩, ⟨887, "DU/2011/622"⟩, ⟨887, "DU/2011/1016"⟩, ⟨889, "DU/2001/43"⟩, ⟨890, "DU/1997/602"⟩, ⟨892, "DU/2004/959"⟩, ⟨892, "DU/2005/757"⟩, ⟨892, "DU/2011/622"⟩, ⟨892, "DU/2011/1016"⟩, ⟨893, "DU/2005/1184"⟩, ⟨893, "DU/2006/1834"⟩, ⟨893, "DU/2007/1238"⟩, ⟨893, "DU/2011/622"⟩, ⟨893, "DU/2011/1016"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2147"⟩, ⟨6, "DU/2011/804"⟩, ⟨16, "DU/2023/1047"⟩, ⟨31, "DU/2022/1854"⟩, ⟨331, "DU/2024/236"⟩, ⟨698, "DU/2023/775"⟩, ⟨801, "DU/2022/2201"⟩, ⟨850, "DU/2023/2383"⟩, ⟨856, "DU/2022/2464"⟩, ⟨885, "DU/2004/962"⟩, ⟨887, "DU/2002/1671"⟩, ⟨887, "DU/2004/1808"⟩, ⟨888, "DU/2004/962"⟩, ⟨892, "DU/2002/1671"⟩, ⟨892, "DU/2004/1808"⟩, ⟨893, "DU/2004/962"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1367
