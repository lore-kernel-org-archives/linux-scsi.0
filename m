Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046408;
	b=zQP8F4yPmKxPSrZz+TLIhtbRhQnEJNwHtLeMngVIXsGzPQIZUJCZwfKDun+i2XGVrUI8
	 or3J7Io0UlSETbSBWk7vEd43uThI3PxJsTGuYW5chc0fqumUHK3CTQMkD5OYuB9Q8eoFP
	 b9QN8cpULqMc+niJ2+16NY9H/I3wbpRj2L8knQSKIdqWpoTL8zDwwSwJqgTAnJPXhnxaC
	 nItcQAZxd5ONuBproWnQ+aORN63zqRKlri+bwZRNHiUJdWLIPEP9NoTQU4q7iKqKiRKSW
	 seDQWV/VccqfTiuNL/mfSJmG32VzjbiT6+XPml+QtEezecGaBbtPwkGuxDy/xqQmVQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
	b=1z10tWfaGhME41W0MuTLkyTjeBPlYOzjXTtHucFRPXI28YkiidRtqLbRTQo3sqhjS1aY
	 gtz7pq21K+JLIYjXPseIH76/ek549pfkx28O4e3gY8o13Wz2h9MPOUBPOd3Bkq/n2iAON
	 AGvGlPPR5YGqvZIRRc/cTGeoiU4wbJsGWNACuMPqH6G5zKKVoRyUdoKHIIXxoxqhDuANM
	 SDn/iqXI/BWCzv3q/F+mPYKeVkHLybc/1I5i0MbMpUJgJ0HwG/i54AaqeOtSyKTVhfSdF
	 qsNX7036ip6Z/x/52rOFEJuuMcCiCEEXyZ6lHfJWMZpEg5xJ2fFZ4muB5hFTdWmZnjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+SfiUuM;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1A4606A325
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F1A4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+SfiUuM
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso47573275e9.1
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 05:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046405; x=1796651205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=h+SfiUuMZk8BbwUI2IWl9bsVvC9czHUgrjF7JOo/xI1ol4y0SHbSC/6kNggts4ejGB
         rj5E2xgj2FpvHrgkV3AYhW6cf7HsX2jsS2Qyrwz5MtPzlm0UOcIr1wWWJwt0NneP+JeM
         BRz6wiEG075+Cpehm4IMop+iFTKaVINDa+92z9b+RCGrLzRjkxHtlTcsojPHDrS0Kclf
         odn5/V9IE3UiraFfOrU9sjiM5LrFcd1mX9met3dpWLUHM1CWoehS99Q+tFvHi0AZxfSL
         pgnF19JleNzu4lrN5KmSK9fxlW0+hm8rjoIzg0GuNVj9wz3J95rcKNz+7tfDUJfZojW7
         AOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046405; x=1796651205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=RB38ga8Uhx6Tu1AOaqy9jALEUKUdl6ALRHv/mSuivGbZZcnZaMkk8UEOC39fdA66v1
         QNbUPF8h9+pqEukka2A9RqohzMs2geJw6V1ktJv0P4LL+KaOuYQRk4EC4fVuC84Yjjfz
         nk+6jDMUx1VI4D8SG1tmzWcvv14mw2aKZzhQ5mntEVxT92eG/6XzwDYgloNMkGGMEloa
         1yEu0Qhsi+ykY7+/OL9U50wIe84nFaGrX0aWM+E57VPet97qRWO6gqTy1rBuWbSdV1Gl
         l73gR8S8j2PhEztddZocSaMMemOWXN1SHMdjaAnckCZiD3KNMqg5KYuNxl/W3g59Uuuf
         RcOg==
X-Forwarded-Encrypted: i=1; AL+hErF1w322osXwBTE1VYUDV1NXYsxIoKvv6OiUzmEXkHHNRMr+JWZUwcFUWlcqCcyI64WxWVyMm1Jexm8e@vger.kernel.org
X-Gm-Message-State: APuU4Z+0EedgUc8rj5/I/07puF+BIJMhld/6Vx7z0ZxFc271oIErjUIE
	Swa1x1510i5RKkAjkmLu9/l04Qjnc/d++bkfhvxraDfW4A0AIQkcJjFx
X-Gm-Gg: AZFdTZcKFMYi0hLuCLkORaEwW/1+/2isOc9067OSKJjPDWWefvUJiq8AFu3sYZCK2HT
	O4mzVOC8h+ku4X2w0LF8nTi+gS6zA1HdXyRfmnQyUTCn2vf4fHN+1SbVb3ufGHriybIEWwTpXeU
	seCfw7aGauMHtzn8TGLjXMlu8tUaJWAh2m+RUHlcuLpsSod7OT3gwY0bkzQL3dvF8z5isorJA3O
	4zdJhLbDRUU7vbXYMLBwX24dZUDwpNP+HYrVSoAfYDU1G60sPD87Yw8cGvKG434uUpjtbFGjP4W
	YvhAZqQN4NNx/OjpcXq4oumBrvefviuuecYImAojtqbXBE4o0+PFPeNkT97JvZ3iEWPjyRjbqbW
	81deX9kn4T3ZXXgRm13SJs1iHGeq8vWh3g2MlCow2GWM0MIpUkisi5vHg2iz1viaZCjbnjoD4vm
	Me3RSp18sAHGrP8GoCXPCUJBXiG1DoB/LX3XNYUynQypqYrrwC1IbAUmxWyb2T+6Wsesxw+wUNU
	tNcTQyLg9QnihIQ/vLegfH8rwjvQ39oqA9PHMkhTfh2d7lH+fEzZzXPh7sbztS/RxYXCXs5WdZH
	SOniMHMY7zGihclBYMPt0a7Gfl+B5Lm4m6q+MQ==
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr690779085e9.20.1796046405488;
        Mon, 30 Nov 2026 05:46:45 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:44 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:19 +0000
Subject: [PATCH v4 05/12] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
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
Message-Id: <20261130-halliday-dts-v4-5-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=LnBBJKb9fDjzFgKcPxLWG+G1ECrWNheGC13yLk2PP7U=;
 b=c6tUuELqcxoOegptaENauhi8EkPTQw59VHmF2UXlGQ5nr8g3xZFJZd4li8Vxmq/VjhOAL66CR
 MdchfyHGduACh+Pa83YitVwInYpaLuYqAqAQef1ZD3OCkrA7GRsbgSh
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.55.0

