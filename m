Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300681;
	b=ZZmGipr9Q89rTq1K3/VnyFG5wWnpKZiCxzLxIhI6zVail8hryhDUYVijTqfzIRHaxDVg
	 CT1Q5WL/WrCoctv+VH+Ap7J31Bi32G9b5cOBeGD9XfGfK65CG+0qSrywYmec/N3jXKMNS
	 buGomgmGXJV1nj+yCmTm+ufiDBJQeSHUKckc+J3X2MkEnn6ebf57Z41oxGA6GfPoghYH9
	 S7vX03bw7KtzBsLIpGl0nXJh+3lSexnZUjdVYZWQYenaRGYMhLtAlAVUe7XJy0H6h7gVE
	 xvCKwMRo7DpZ2duhCeLXJKk+d8GwJv3LSRSjQCL6pgAbjdMjdQz8FlG3Aho9Va50ZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300681;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iVr4bFZjUbEOpKhhfNrirlv8oZkgQUM1ND9iD48XUCg=;
	b=bzItJ2a6XObPIMXREd5w5jNTUhg8Wc3oH5ExQVykCzAezQsBwdTlLgS9SdgDDYrH9rYN
	 HH07SyioQntKlj11eey1UfqO2rzwi3oxJjZUAcbV7F49z9GiWuA1jCGIiuRlWNDoC/WA/
	 AaASsNsIc5c80CVdMh/9Ion83GTeppyR8MXJDx4CCphV+nlrvbrGrrydbL/S8SH2Xo1bI
	 v3pg29miDcM/VJPkZmEBubzU4klZ/24WRltKPWoBSjZVac2VHolQcw+OkyJUh9fhU8Gza
	 uumC8PcFrVzwSvCHbjaAK0IULGTJQaCt7vjnoO2ILbQxfBmXOi8c2MJUtSCcMSo7Kjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8+snafc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3354606A688;
	Thu,  3 Dec 2026 12:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8+snafc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 501A91F00893;
	Thu,  3 Dec 2026 12:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300681;
	bh=iVr4bFZjUbEOpKhhfNrirlv8oZkgQUM1ND9iD48XUCg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=n8+snafcYcZw2Cjwz8TihCJkHrIietHlaNkrv2THamEavl3Zy9WpNCmTjHxktzQOH
	 qTVjAWR5j+LwM0U7TCC/oLhlTa3CZbM3YcA49+GwSu7680dVNuiy2DljkkMj54zZ4V
	 PLe568TIje2mMVYqn8pmt1Kni4n0t2S1nhDwkL2phYbIVwsnqtpwpU07OkZsW9sYZk
	 Xg/wDfeoulkPbee8TCwAKHrsJzs0na72YdC8Sbfg7MTLxu/w0ZeYgxTX/fbjctzkdr
	 MakehvI7M5BMt5mWtQDP0BG9KgDM19B9rZa2blfG0u29Wt3sTzExgvxnBMQt5FRbVs
	 ovOP387oUReuA==
From: Yixun Lan <dlan@kernel.org>
Date: Thu, 03 Dec 2026 12:23:52 +0000
Subject: [PATCH v10 1/2] scsi: ufs: spacemit: dt-bindings: Add UFS
 controller for K3 SoC
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-08-k3-ufs-support-v10-1-d7120b1be330@kernel.org>
References: <20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org>
In-Reply-To: <20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Avri Altman <avri.altman@sandisk.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 Jennifer Berringer <jberring@redhat.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Yixun Lan <dlan@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2543; i=dlan@kernel.org;
 h=from:subject:message-id; bh=ivooKM96SljHLqxL87Ozdq/dzkstOfA1jTQwgvew77U=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrEV9yYDosGNrGKg2l7bLwcr9eP2XGJHaYxLPnl
 tzdQPnDr7eJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaxFfchsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+3C5A/+I8DXcpnVpyn7ymFr4MNifPSCyVJ3z0Q0EcGr27+1R8XcZNsR5eshn
 ckV2pZ/7qf+1jQBkUdSoGqUjDIQ8aX6O8EYHedH/ys615rIWmZ/ct/heUyd9+/Lk75OrMw/cZcN
 j4b0QffHS5C4XdN76MxDTDu9UUJJ3sYC95rBzecuCH7jtyvqbsyEQfxRJnXldMKeiED5N+7xp4/
 wub9JQbE4VVvLWJ1E6S47STcZOKcTr2mkW59q2XcJlv/Bu4AyNOxUNWyWxeoGtA/mXX5mwg3MLo
 YbcwfI3yt04BvUsDgKF+NTYf8Yo9OSjR98yWJHyiGycO6ZOdKecWNiyla1fVHKHXY+C2Mw06b2j
 MTHPe/x2GFEdKgbC4FGNx37G12b/q9iThj1ikA5uyLauZSG376ET2QsvOy324gTVj6S8ttaf750
 v25Tv8IWRfKM6wfP1+3bDfuqxFqP26AUCdhdlWv7veEVliwuiqbiTB3AkQj7pAUEY9hThndWVAa
 KJ/lpbMy5wUxKCdTgNHT620yzTgaL5p5yocJfqOlTJVXDxsPdgaEn8pEx+8eIFOFFCFF9nCIecN
 uqdaeX8Yd0a5qzK8sFacctAKhbOCTob+wbwsT3gn4E1xkpivZHPgDrK8Db6F+yhQ/E2zXWUvi+Z
 TViDe7nf+7Qozm+sx6ZFwrtsCzavQQ=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

Document the compatible for UFS (Universal Flash Storage) Host Controller
which found in SpacemiT K3 SoC chip. Its features are listed below:

- Compliant with MIPI UniPro v1.61 specification.
- Compliant with M-PHY v3.0 specification.
- Compliant with UFS HCI v2.1 specification.
- Supports up to 2 Tx and 2 Rx lanes, up to HS-GEAR3 5.8 Gbps per lane.
- Supports standard low-power hibernate to reduce power consumption.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>

---
Changes in v8:
- rename to "ref_clk" clock
  UFS core will search specific "ref_clk" clock, retrieve the frequency,
  and then set bRefClkFreq, see ufshcd_parse_dev_ref_clk_freq() and
  ufshcd_set_dev_ref_clk(). It will also set keep_link_active feature.
---
 .../devicetree/bindings/ufs/spacemit,k3-ufshc.yaml | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/spacemit,k3-ufshc.yaml b/Documentation/devicetree/bindings/ufs/spacemit,k3-ufshc.yaml
new file mode 100644
index 000000000000..2d1b066b4187
--- /dev/null
+++ b/Documentation/devicetree/bindings/ufs/spacemit,k3-ufshc.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ufs/spacemit,k3-ufshc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 SoC UFS Host Controller
+
+maintainers:
+  - Yixun Lan <dlan@kernel.org>
+
+properties:
+  compatible:
+    const: spacemit,k3-ufshc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 2
+
+  clock-names:
+    items:
+      - const: axi
+      - const: ref_clk
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - resets
+
+allOf:
+  - $ref: ufs-common.yaml
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    ufs@c0e00000 {
+        compatible = "spacemit,k3-ufshc";
+        reg = <0xc0e00000 0x40000>;
+        clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
+                 <&syscon_apmu CLK_APMU_UFS_REFCLK>;
+        clock-names = "axi", "ref_clk";
+        resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
+        interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
+        lanes-per-direction = <2>;
+    };

-- 
2.56.0

