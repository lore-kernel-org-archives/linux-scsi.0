Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900817;
	b=zLAxdCbMjkvSAMc4u/0S17yA8vWS5Ohc1fknN1qDcPTOW62MPUDvZdPgyRAvgv0ZgD7U
	 mn9KHllcXtj/xPUFaFoCBqaPwB4lybXXSfNBLizwsLo0Mey/WiRiaTwI9Ij41VWP3oykn
	 kQXKyVZSaYEsVuFsK+dr8RR/tCIKN2ja0IKpsR18frpbTJkQes0TchJy3VKOyf/NZsfyk
	 14jkRyNU79zpKz3m45fPHNM07KllXErUP9iF5Shx6JF4QjjKXZGIBGh/aUJPro5MGj82K
	 nw1nLc/+QVJHw7gV1zWRQc8Rh9n46P/Z6rnLplpt0nF5wi6vLO/3fNk35fhDk/jCyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900817;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iVr4bFZjUbEOpKhhfNrirlv8oZkgQUM1ND9iD48XUCg=;
	b=ch1eNzR96PCp4wfBPusDKa38ckkjXwRDK4p9Od9vo2B/s9BFvg4MlA75nRmaufmh/5/b
	 Guwxuwk9OUM/fYvxYAwMa7Nb7Hw9vG5DJYAStQgA1ZBqOJSDkttXI/X3rPmSkBVrlrpz6
	 HYZ3t8adUAV3FfAneU8cHrzKCn9zi56XYN8WCIYLN8e/L1fw6tLzkagufxu9ISom2uKco
	 iEcKdFQZ+D59csCqSMrUBD2FJYIrQJpO7vCTmnPpDIXZMrd7aMQDUUTS3DVTSIVkZAYM0
	 qIl3U8K5N9DOWifPDg/aYZVOLW8+pIPyvWZzMgiZouTRwOpxuFFQ9B1oEhPdEgAcesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7p09m4W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2DA606A325;
	Thu, 10 Dec 2026 11:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7p09m4W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5D51F00A17;
	Thu, 10 Dec 2026 11:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900817;
	bh=iVr4bFZjUbEOpKhhfNrirlv8oZkgQUM1ND9iD48XUCg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Z7p09m4WtOewoSkajy4xmqHCK8JV+54VRNQQfOpkg3heRe7Nwi1+u2BPaB+S6FgLE
	 /kUPvyeq73dySmQ0NymcW+rDNNLI85vdIivNtZ2xzlcqALumXnvGcP9+UBn2G5gbCh
	 RbCJQwQlkvirZ+5ILXJuRqDdyfWJsY3SU0v7ej6NajOMu59uZdTBE5EW3q4JzE/I5K
	 vGEi8NHXkxH0tCG+4hdHo5Ro03cVHcxDESveDeNbLKtRmmg0hIDi6nWPmrj92sWFx9
	 vXBsOKAe3ccVn7Ym+rWB8Q874HtjT8SMgN0SlFnWc5tnjsMCiNsrrjeR5sQO0yLiQR
	 d8XvuUFeBnu2A==
From: Yixun Lan <dlan@kernel.org>
Date: Thu, 10 Dec 2026 11:06:31 +0000
Subject: [PATCH v11 1/2] scsi: ufs: spacemit: dt-bindings: Add UFS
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
Message-Id: <20261210-08-k3-ufs-support-v11-1-de2596340591@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
In-Reply-To: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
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
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrGoe+xmFm4JNP4NV4VVgXVbyTRzS7DLXXzLqmj
 ezOH/9cUPWJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaxqHvhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0xcg//RaE9GirqWvBwNOfdNmqc2iCjmDf8slo4nwyht5hRAhcX4yWon8zlb
 f27uiTmz/aPeltUiWLjg8SxpZrZpDWzuRHE3EKuP4mMzq9BM9YnZbn4W/Gmi+RsvdyykKnqkhvf
 eRQz/fMnIbtkqndfWor+oRJ5pcQkGrZZnp643c8sRJgZbPTS78uVjZnQ5dCVnJTdIL7jt2lxnww
 ASqnASmZke1Ce02yYa0vy+SpAgFb9g4XwUZ35Q+YtpbHViVS0bp7w7HEUlUzQMuEX6xtYRMoUo0
 OWeYV+nztBTB87ibnDr2oeUsZ1TiVyQrD3RIXvoZHs01glByS+XjpDCYkn+RW0c7+80CWDHkQGB
 hsLmwjyiiUq+GyhBrFbPjcB9D1yEhGI40aLVR8kocQUBX6ccL3Xghss8Vg1kU9P5QZ5Udb8YKTN
 6WbYFEMtU2F7t/Lz/zxCV8YKhakc99JccWJP4bHl/1saAr6/d+aTRIff6nZnao2KA5aaiy7svpk
 ZPio40QNKrtl8hYMSEVM16hKvMcgwnvn0OB5M87Of6HKlHQojOOZhj/bfTUhXcmHdRFDRFBapoF
 29q0TIYRWwFmU1/Me5fHD/s2oEwCUfLCf7RyKHTdX7X9rvoHrkRJ5t5WeVXOOhdWZWuV8HUwJps
 VeLbyVYRHWvD2GG9hj4wQFVHvfWLng=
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

