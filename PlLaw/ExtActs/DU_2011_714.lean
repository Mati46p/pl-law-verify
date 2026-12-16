import PlLaw.Ext

/-! DU/2011/714: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_714
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1998/607" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/67" => .uchylony
  | "DU/2011/714" => .obowiazujacy
  | "DU/2018/577" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/269" => .uchylony
  | "DU/2022/2250" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2024/334" => .obowiazujacy
  | "DU/2024/632" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1615"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/714"⟩, ⟨1, "DU/2023/1615"⟩, ⟨4, "DU/1960/168"⟩, ⟨127, "DU/2024/334"⟩, ⟨127, "DU/2001/1070"⟩, ⟨127, "DU/1997/753"⟩, ⟨133, "DU/2010/1228"⟩, ⟨146, "DU/2001/1070"⟩, ⟨154, "DU/1998/1125"⟩, ⟨157, "DU/2001/1070"⟩, ⟨159, "DU/2001/1070"⟩, ⟨160, "DU/2024/878"⟩, ⟨160, "DU/1974/141"⟩, ⟨165, "DU/2009/1240"⟩, ⟨223, "DU/2001/1070"⟩, ⟨236, "DU/1998/607"⟩, ⟨236, "DU/2001/1070"⟩, ⟨236, "DU/2011/714"⟩, ⟨254, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/269"⟩, ⟨127, "DU/2022/2250"⟩, ⟨133, "DU/2024/632"⟩, ⟨154, "DU/2018/577"⟩, ⟨160, "DU/2023/1465"⟩, ⟨165, "DU/2023/1270"⟩, ⟨254, "DU/2023/1550"⟩, ⟨270, "DU/2010/67"⟩, ⟨270, "DU/2001/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_714
