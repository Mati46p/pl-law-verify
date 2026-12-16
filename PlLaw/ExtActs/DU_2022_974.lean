import PlLaw.Ext

/-! DU/2022/974: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_974
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/938" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1326" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2021/1565" => .uchylony
  | "DU/2022/470" => .uchylony
  | "DU/2022/671" => .uchylony
  | "DU/2022/902" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/1185" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2759" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1287" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/34" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/686" => .uchylony
  | "DU/2024/69" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/799" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/974"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2023/1938"⟩, ⟨2, "DU/2024/1222"⟩, ⟨4, "DU/2022/974"⟩, ⟨5, "DU/2023/1938"⟩, ⟨6, "DU/2024/1222"⟩, ⟨34, "DU/1997/152"⟩, ⟨39, "DU/2011/654"⟩, ⟨42, "DU/2011/654"⟩, ⟨61, "DU/2001/1381"⟩, ⟨99, "DU/2024/1222"⟩, ⟨99, "DU/2002/1204"⟩, ⟨105, "DU/2024/731"⟩, ⟨105, "DU/2024/834"⟩, ⟨106, "DU/2024/1221"⟩, ⟨118, "DU/2022/902"⟩, ⟨118, "DU/2001/1198"⟩, ⟨121, "DU/2001/1198"⟩, ⟨143, "DU/2024/1222"⟩, ⟨143, "DU/2018/649"⟩, ⟨161, "DU/2024/1222"⟩, ⟨161, "DU/2014/827"⟩, ⟨180, "DU/2023/1234"⟩, ⟨180, "DU/2010/1131"⟩, ⟨184, "DU/2005/938"⟩, ⟨187, "DU/2019/1326"⟩, ⟨187, "DU/2004/2702"⟩, ⟨191, "DU/2024/1222"⟩, ⟨191, "DU/2010/1131"⟩, ⟨191, "DU/2005/565"⟩, ⟨225, "DU/2010/1131"⟩, ⟨256, "DU/2009/419"⟩, ⟨264, "DU/1997/152"⟩, ⟨272, "DU/1997/152"⟩, ⟨301, "DU/1960/168"⟩, ⟨310, "DU/2001/1381"⟩, ⟨319, "DU/1997/152"⟩, ⟨327, "DU/1997/152"⟩, ⟨352, "DU/1960/168"⟩, ⟨358, "DU/2001/1381"⟩, ⟨431, "DU/2023/1185"⟩, ⟨431, "DU/2005/1411"⟩, ⟨434, "DU/2001/1381"⟩, ⟨501, "DU/2023/2760"⟩, ⟨501, "DU/2024/879"⟩, ⟨501, "DU/1997/926"⟩, ⟨528, "DU/1960/168"⟩, ⟨529, "DU/2024/1222"⟩, ⟨529, "DU/2018/646"⟩, ⟨554, "DU/1997/926"⟩, ⟨555, "DU/2018/646"⟩, ⟨655, "DU/2002/1204"⟩, ⟨656, "DU/2002/1204"⟩, ⟨738, "DU/1983/173"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨34, "DU/2024/1287"⟩, ⟨39, "DU/2024/799"⟩, ⟨61, "DU/2024/686"⟩, ⟨99, "DU/2020/344"⟩, ⟨105, "DU/2024/34"⟩, ⟨105, "DU/2004/1800"⟩, ⟨114, "DU/1997/117"⟩, ⟨115, "DU/1997/117"⟩, ⟨116, "DU/1997/117"⟩, ⟨143, "DU/2022/470"⟩, ⟨161, "DU/2023/2759"⟩, ⟨180, "DU/2022/671"⟩, ⟨180, "DU/2023/1941"⟩, ⟨191, "DU/2024/307"⟩, ⟨256, "DU/2024/69"⟩, ⟨301, "DU/2024/572"⟩, ⟨501, "DU/2023/2383"⟩, ⟨529, "DU/2024/236"⟩, ⟨738, "DU/2020/164"⟩, ⟨765, "DU/2021/1565"⟩, ⟨765, "DU/2010/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_974
