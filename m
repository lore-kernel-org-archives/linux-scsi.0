Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627397;
	b=p5zE6BgKTuzDZmkIh8lkP7KgM9kg0+u8dd/eEEl476iXfqVJZjPQ84hHn6Kmaae2uyOI
	 d/Nt/OXHWygprT7CHwFBNQYkgNzrfud8dabGgkdt8EBrpsWX93/76V6gyTUE+lljjZ4+u
	 5pg3YbKf1Iv6PUk0QhrjlOr93nx1WnLWPm1WI57Kdlr60auPnZ2fXPxxtaxF1WZyvhI18
	 JID5EE0oBRWI01f2Vkp8IsYhP15tqGNECqTyeq2B5WtZzQqULzrcV9Frd86LrwOgrxml0
	 CU68Gdnc/3hxPkUhlsiooTK99Q261Dt7nun3xqcSUwbi5u0Gsr4JpkltwNPZeh94feg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uOmkpscfOMQRSPiECsP4AghLYLncuXtv3dKEhB/Q2Z0=;
	b=12w9CIdFjiQ0TJ6Eunf4biIs1al+gYtayFNtlh5ibFhn63FnfsMXR8wo+KgzyqZdyZ58
	 FpuDp18cET7L/CNlL8gul8tDs9d5GgXdclSoYUiiay2HzZ+aTCSizOGPPwGy7C8ATIHp0
	 xNZcgnU+hA3234Fe0UqxIaEyOveM3mYKyzWui61ZfIbBnfIluCwBUB8LwYQtWf/JQjeO9
	 mXXaga1Tpmw1FTMTbx9QQb/UR17GSYT7iQ2BPl8TFgANMtOLWJrS2OeTSfDJMqyn8t7KY
	 AspZZfcoGCGM527/PYIxh64aBBlyR4Vr814cM3xgzZdtVX0V3pMWgz+7glVRzxVAGXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DnQXD8F5;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BE9606A690
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BE9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DnQXD8F5
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56bf0629c1so1170975566b.1
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627396; x=1799232196; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uOmkpscfOMQRSPiECsP4AghLYLncuXtv3dKEhB/Q2Z0=;
        b=DnQXD8F5Pl5NYVBKNwv68R60wLbhOyYHPsA5Zlt15mosUIqCzTC7fTi86g0APidSMB
         qYCGZ6rDDkoa3tsfIcSjGAYwsOY2Zol5eNS6vX76EBhpNEKYRFYXmqa3uSpk1oh72gEv
         rx3HTxm7xv85AB8JsBbUHFHuozknEzhAg5INtKso+2OVoOQCXWYlj8AYt5+RNEdWHYRP
         tfaHBzYzevsnwVR9D32zhNM9r5XZsLbhNehoF9f6q/pRT6saXMEA3U9+5JjkNZRjl+Zp
         gSKvm0B/CtgbNz6pDcClqf1lgMJ3yiE+xhrUTQtuw7gtOzrdAr9/RKnOaMzuxLNUbsTR
         oy5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627396; x=1799232196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uOmkpscfOMQRSPiECsP4AghLYLncuXtv3dKEhB/Q2Z0=;
        b=pywJlq35MeTR9alCxA5hMFIDll/1L3cPGSgw5w2mXIofNjzLQHtEr/EzIbkJNeetmx
         ndV/hAEzlyK6Xe6i6bQJDbPU1xRr5nudhRCOnFl67S97N+NYf5KVJ815MRy511Cfw9d5
         2iXulaL8teu9wcDUhxD+vzD6m3mkwIb2ZD3cbprr3m21DxPPO7WqmQUiRmW65yvJsVgf
         RINhLkjPwAJNMvkfJZbmEYtQASXMBZXwIsNE8eVpi6qMtJw2EK6otHlTUwjCaO9cEISG
         vKUZxhjS3d8Twz64/OmhY+uR12YLclq0dbeHaMI0RUI5eQXSDNaH65Qpk1I3rJcKhtNK
         uO9A==
X-Forwarded-Encrypted: i=1; AL+hErEm0edMfqqRwHK3M1d6E729wVBeIVX7U6AgXpN5xhYNCrSq5oNQB7utr+dZF94ImEZcJ105Vjje99/o@vger.kernel.org
X-Gm-Message-State: AB4q+uGKSyFgRsz+733ueIrH60c0zvezBcacRpTbnszAPCNoG7gmYZsJ
	wWpm0UXDk+BXCDe9TcURoXDXebqXeF/7+hvw1x1XPjlFv0Bh4SWGVkbuSJEQPF6VGFk=
X-Gm-Gg: AZFdTZcWENyv2MgRAluyYf5LdCwUgKli1a5aoqr1QVrOBStDfpRAiN/krOgQbzNolxZ
	QRxVKlNcKA1ABRWsIiEzUYgWMmEOYxvbGFfyhfvS/EP8hZv4wan0Qon+q9b2a8pIfCNKpCMllCG
	g+Mf15w+xEVE7VcLqzIy12AvTx2LHVtpzAQ1lptBn5yNUrLjIkzkmtBCJm3Tu/R5QTUK+wNoixU
	f31lNHH/sAoA8xa8yIqeVjKWFwexP42jK4C9hTnVcZ1w5TGMPoisvVE1u9EztlEdQ9FLQls4N2o
	7V5Gje7ZOw2OSUoIdbK9RwzLsnLQN1hEPuTWm8xFbWehZoI4zyY/bO5uZPYhFEg5yPR6F8NcbQ0
	bkT5WJjZ6K7PqrKVhngqFcM0uxMkES7FD7VEiukF0xKSqUpSFkIdKIMBj5XmAaChYTpggWQ2PAR
	jtS/IcnS/dwRSV27FlPkrwL1TdISTL6v61SmzwfUfO+4Xqqw21CXwa1x7E/YyD4vOuGFsyf6SQY
	qQPUCz2hlDEyw5rPdOQA5KS78RACt1Sk8ei8jyPIoSH3uUaslpHFS0lU3dgIfmFb6RqT5Kd7kw3
	a+YwlBc+Llwsdd17vzL/CzL/uaXGlb25XampfpaA5w5O89ZDSYyjXZ82idQc3jJwywkF+twDOzU
	DtEhB8XU5L5nq1mLRMbpvL6L5yKV3vKdEJU0QwiQ=
X-Received: by 2002:a17:906:630c:b0:c59:a638:775b with SMTP id a640c23a62f3a-c59e126d839mr1507158866b.8.1798627395973;
        Wed, 30 Dec 2026 02:43:15 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:07 +0000
Subject: [PATCH v2 02/15] scsi: ufs: dt-bindings: add google,lga-ufs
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-2-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Add the devicetree binding schema for the Google Tensor G5 (Laguna)
Universal Flash Storage (UFS) host controller, a Synopsys DesignWare
UFS 4.0 host controller integrated behind a Google wrapper.

As in the amd,versal2-ufs and starfive,jhb100-ufs bindings for other SoC
integrations of the DesignWare UFS IP, no generic Synopsys fallback
compatible is added.

The controller does not implement MSI-based ESI. Instead, it routes 16
dedicated interrupt lines directly from MCQ interrupt aggregation groups
0 through 15 to the GIC in addition to the main UFSHCI interrupt.

The Synopsys DesignWare M-PHY has no register block of its own: its
control bits live in the wrapper, its firmware SRAM is a separate
region, and its internal registers are only reachable through the host
controller's UniPro DME interface. Describe its reset, firmware SRAM,
and supplies directly in the host controller node rather than in a
separate PHY node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../devicetree/bindings/ufs/google,lga-ufs.yaml    | 187 +++++++++++++++++++++
 MAINTAINERS                                        |   1 +
 2 files changed, 188 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml b/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
new file mode 100644
index 000000000000..a406576c398d
--- /dev/null
+++ b/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
@@ -0,0 +1,187 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ufs/google,lga-ufs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google Tensor G5 (Laguna) Universal Flash Storage (UFS) Controller
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+description:
+  The Google Tensor G5 (Laguna) UFS host controller is a Synopsys DesignWare
+  UFS 4.0 host controller integrated behind a Google wrapper whose control
+  registers are in the "top" register region. The integrated Synopsys
+  DesignWare M-PHY has its control bits in the "top" region, its firmware SRAM
+  in the "phy-sram" region, and its internal registers accessible only through
+  the host controller's UniPro DME interface.
+
+allOf:
+  - $ref: ufs-common.yaml
+
+properties:
+  compatible:
+    const: google,lga-ufs
+
+  reg:
+    items:
+      - description: UFSHCI registers including MCQ and inline crypto registers.
+      - description: Top wrapper control registers, including M-PHY control.
+      - description: M-PHY firmware SRAM.
+
+  reg-names:
+    items:
+      - const: hci
+      - const: top
+      - const: phy-sram
+
+  clocks:
+    items:
+      - description:
+          Reference clock output to the external UFS device, distinct from
+          the internal M-PHY reference clock.
+      - description: HSIO_S auxiliary clock.
+
+  clock-names:
+    items:
+      - const: ref
+      - const: aux
+
+  interrupts:
+    items:
+      - description: Main UFSHCI interrupt line.
+      - description: MCQ interrupt aggregation group 0 interrupt.
+      - description: MCQ interrupt aggregation group 1 interrupt.
+      - description: MCQ interrupt aggregation group 2 interrupt.
+      - description: MCQ interrupt aggregation group 3 interrupt.
+      - description: MCQ interrupt aggregation group 4 interrupt.
+      - description: MCQ interrupt aggregation group 5 interrupt.
+      - description: MCQ interrupt aggregation group 6 interrupt.
+      - description: MCQ interrupt aggregation group 7 interrupt.
+      - description: MCQ interrupt aggregation group 8 interrupt.
+      - description: MCQ interrupt aggregation group 9 interrupt.
+      - description: MCQ interrupt aggregation group 10 interrupt.
+      - description: MCQ interrupt aggregation group 11 interrupt.
+      - description: MCQ interrupt aggregation group 12 interrupt.
+      - description: MCQ interrupt aggregation group 13 interrupt.
+      - description: MCQ interrupt aggregation group 14 interrupt.
+      - description: MCQ interrupt aggregation group 15 interrupt.
+
+  interrupt-names:
+    items:
+      - const: hci
+      - const: mcq-iag0
+      - const: mcq-iag1
+      - const: mcq-iag2
+      - const: mcq-iag3
+      - const: mcq-iag4
+      - const: mcq-iag5
+      - const: mcq-iag6
+      - const: mcq-iag7
+      - const: mcq-iag8
+      - const: mcq-iag9
+      - const: mcq-iag10
+      - const: mcq-iag11
+      - const: mcq-iag12
+      - const: mcq-iag13
+      - const: mcq-iag14
+      - const: mcq-iag15
+
+  limit-gear-rate:
+    const: rate-b
+
+  limit-hs-gear:
+    maximum: 5
+
+  power-domains:
+    maxItems: 1
+
+  reset-gpios:
+    description: Device reset GPIO (active low).
+    maxItems: 1
+
+  resets:
+    items:
+      - description: M-PHY reset.
+
+  reset-names:
+    items:
+      - const: phy
+
+  vdd-mphy-supply:
+    description: M-PHY 0.75 V supply.
+
+  vddh-mphy-supply:
+    description: M-PHY 1.2 V supply.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - reset-gpios
+  - resets
+  - reset-names
+  - vdd-mphy-supply
+  - vddh-mphy-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        ufs@3c400000 {
+            compatible = "google,lga-ufs";
+            reg = <0x0 0x3c400000 0x0 0x10000>,
+                  <0x0 0x3c410000 0x0 0x10000>,
+                  <0x0 0x3c700000 0x0 0xa000>;
+            reg-names = "hci", "top", "phy-sram";
+            clocks = <&hsios_ufs_ref_clk>,
+                     <&hsios_ufs_aux_clk>;
+            clock-names = "ref", "aux";
+            interrupts-extended = <&hsios_multicast_aggr_6_intr 17>,
+                                  <&gic GIC_SPI 542 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 543 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 544 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 545 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 547 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 548 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 551 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 552 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH 0>;
+            interrupt-names = "hci",
+                              "mcq-iag0", "mcq-iag1", "mcq-iag2",
+                              "mcq-iag3", "mcq-iag4", "mcq-iag5",
+                              "mcq-iag6", "mcq-iag7", "mcq-iag8",
+                              "mcq-iag9", "mcq-iag10", "mcq-iag11",
+                              "mcq-iag12", "mcq-iag13", "mcq-iag14",
+                              "mcq-iag15";
+            pinctrl-0 = <&hsios_stby_ufs_refclk>;
+            pinctrl-names = "default";
+            power-domains = <&hsios_ufs_pd>;
+            reset-gpios = <&hsios_pinctrl 0 GPIO_ACTIVE_LOW>;
+            resets = <&hsios_ufs_phy_rst>;
+            reset-names = "phy";
+            vdd-mphy-supply = <&ldo_1s_reg>;
+            vddh-mphy-supply = <&ldo_24s_reg>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..9bc4a17418f7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11615,6 +11615,7 @@ F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
+F:	Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
 F:	arch/arm64/boot/dts/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog

