import PlLaw.Ext

/-! DU/2023/1784: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1784
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/556" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2008/525" => .uchylony
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/1969" => .uchylony
  | "DU/2019/1832" => .obowiazujacy
  | "DU/2019/2384" => .uchylony
  | "DU/2020/123" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1233" => .uchylony
  | "DU/2022/1467" => .uchylony
  | "DU/2022/2253" => .uchylony
  | "DU/2022/259" => .uchylony
  | "DU/2022/854" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1606" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1974/141"⟩, ⟨17, "DU/1991/234"⟩, ⟨18, "DU/2000/1037"⟩, ⟨19, "DU/2000/1037"⟩, ⟨20, "DU/2000/1037"⟩, ⟨21, "DU/2000/1037"⟩, ⟨22, "DU/2000/1037"⟩, ⟨23, "DU/2000/1037"⟩, ⟨24, "DU/2019/1832"⟩, ⟨24, "DU/2002/556"⟩, ⟨30, "DU/2005/551"⟩, ⟨67, "DU/1991/234"⟩, ⟨84, "DU/2002/1204"⟩, ⟨133, "DU/1991/236"⟩, ⟨146, "DU/2002/1204"⟩, ⟨151, "DU/2000/1037"⟩, ⟨157, "DU/2000/1037"⟩, ⟨168, "DU/2000/1037"⟩, ⟨169, "DU/2000/1037"⟩, ⟨190, "DU/2002/1204"⟩, ⟨204, "DU/1993/211"⟩, ⟨206, "DU/2023/1429"⟩, ⟨206, "DU/2023/1606"⟩, ⟨206, "DU/2023/1615"⟩, ⟨206, "DU/2023/1667"⟩, ⟨206, "DU/1964/296"⟩, ⟨219, "DU/1991/234"⟩, ⟨220, "DU/2000/1037"⟩, ⟨221, "DU/2000/1037"⟩, ⟨237, "DU/2001/1148"⟩, ⟨239, "DU/2023/641"⟩, ⟨239, "DU/2003/844"⟩, ⟨240, "DU/2023/825"⟩, ⟨240, "DU/2023/1705"⟩, ⟨240, "DU/2016/996"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2023/1465"⟩, ⟨17, "DU/2022/854"⟩, ⟨18, "DU/2022/1467"⟩, ⟨30, "DU/2022/259"⟩, ⟨84, "DU/2020/344"⟩, ⟨133, "DU/2020/123"⟩, ⟨204, "DU/2022/1233"⟩, ⟨206, "DU/2023/1550"⟩, ⟨237, "DU/2022/1124"⟩, ⟨239, "DU/2018/1969"⟩, ⟨240, "DU/2022/2253"⟩, ⟨247, "DU/2019/2384"⟩, ⟨247, "DU/2008/525"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1784
