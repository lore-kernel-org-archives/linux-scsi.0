Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046420;
	b=u2xRoVp3xgWnwO/s+W+VI9Q+H6D3Fh4EHr4+e8nW1kmiEQktr3YBu0dBjbu56AA5GKWO
	 eFYv1eBNBi7XvZlk4bAkW5UiB3v+4RitXOprdCp6bdZq0QirOnu26NR7DEGnmNBKmgG/F
	 A7wSheRMVCgHLvAzDkSxob4z2YWvbQwNWFja6tDUpFiIOkSovomRpVupFaG6WVu4dITnJ
	 jufwwdqEmiATA5RFGkLetUXwBiPTR1e/66WG+KJSXQ3ni/U6exK98u5vV1O7EjUT8bVm3
	 Q3dZaxpzKYgah+cnGU4pmA7jbCGJvxVPQF52aJWSLFUKheOJ4WyuYqG5H/EvlxQnerQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
	b=ne/V2iEAGnS+0ImOMyX9GsGyEulKcP+5IUWqKvDjX3P6nHqZ5bXczUJyDTwvNAS3jSMq
	 t8dD4GdWJGhJDYy6KZMGjDhk4qAsoKkO7sr8qwCPFaoLnNFblfNgA3g7yyF8JtCRgTdf6
	 Xll3RcIj2SIjWZDfetWDYria//gIv/oBKrHfV/70W5bygKwOK2mJuvRADlUKsyqZyiKZn
	 0YdygCp7RKR6uLCSPBEjcIB9MXxkK8cJ33wZ34I5Vm+veqT2nJHMVIxCKQYWEUnOWNyR/
	 wp26xxMmXPDLp2xgSeQceuEFnrB40nnrsEcF/JP2JK7ujob2WZ85nGnqJy0/EEc+EKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05hhJVEf;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFDB606A331
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFDB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05hhJVEf
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so5793275a12.1
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 05:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046418; x=1796651218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=05hhJVEfwBl4Qrrap2EMbqdlq8aEwepVNlq3yBoO2i9OgmclPUIiifyboiBkXj5fHT
         5JAW/ViaDa2VDZkUzvKJm2o3MgNLAYv280U5fes7aJacvn0ASX6i+IuOnnjejFIfMMv8
         3GabuSW72nW6GwxKPNOGBPcoKtoMdszFq7GcOSTOX7XPZUfZ9sZk9QFSGR0FsHmOdaeW
         9xB8YBqaHmXOdRvP4F01H7sLmxDWr1iW+lwTkMljtBewT8iVrH+tWREZ6FrxLbCR2iYW
         Xc5iiYBZdRNXKzxF+SAtWMv8Tl78+Van4zHd+sE0uO7ZuGNRaskfEjuKwIsvH+o29pcd
         vI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046418; x=1796651218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=L9mn9ymMv1e5QVvglKVmsmiabH2guthSp4i1SFzCaX2iaYBv+MRmKF+H0GadCkYDKP
         8O75x/j74WctX05FRfg4z8YWwloHY7ISqm6JrjMNXmUYFTA6TynxmYrT2jJ7Z6LzcNG/
         U7j40QuNeaV2UVGVNsqUM68SYIys72IMdPgJiw+wnHD48L011kxsfcLbNPnHmh4+Mnux
         q536wSHTFlUmyu8rAeEWwy3uhFXYQFyVJRB7dr0htUjQZv+fhfTMpgEs4NneGJcK4WgK
         gwUQeRzK1rXX4AI4MxYw6YLLaJieNpZGT7XY1eGoTHNGH+QaTGc3W9tI7fS/ttKr/7xc
         Qpbw==
X-Forwarded-Encrypted: i=1; AL+hErFw7CQ/uVRa+JgMR6sd047JlWphudP3HZI3XGa9WHm8vovUIH3QvQv3vkNfq+KFOjRnB0+306zcHlT7@vger.kernel.org
X-Gm-Message-State: APuU4Z/3+eSQjsQE4HNHCEVYUAUTUKeHbYtpqmHH0CWD7LHkFyYu+cCd
	Vrsrn0uTb1tCYzwJExsotHgSEz075f+ZIaiA2MjpGghjuD0Js59PfoNI
X-Gm-Gg: AZFdTZelxg1K/35risSfLTZkRVj7djSL7BhTMVz5b/Eqcu8oABGGYVN3cAf9khHZxtd
	5Wfys726BhLsuNMXsno//kTyrhmnHDR8Y/b2bSclNpOeqpz1jdFy0tMieZ39q8iWVjOd0u+yJJN
	MkbkYLxf0xlcr7iKfrbSvKtUir2+i2/Ve8qiz5QhbXjxFUQmN7SySiVZ+unYJ8sIXjZyjmhb6/V
	RX/CQSDmquy/AfkngpbDbhIfaShuTGxQTeGdiVeeco7961F/BpFiN/X4ho5ro0V3Alk/Exwz7P0
	O/wpfCmLVk9qNrGann7lNI08IWps+VdgejWg9NyazmDGbXAntmD07fKHsTI3mljq1DexZEUBv12
	qbqvEs2cWRc+S7Yp6LR1G4rFhRn/jqtQgAmX9T5CUDxfqBMWlCQh8bhWRH5TbbaaEu8WWlHzwU+
	nlgDWfaFfRs3bmw4aSnku03Kcl21+Afr0Zv03hVemLooaedUiX3EVRuTYqCcY0eE1rdQsKtQh3E
	uEHi81ifvWDNJ5KNpEKNyOorWgiHf1ndPWorsjAcV63TeQ+8zTx0y0QJKYhn1WPfUmctoFt1MXY
	+XigKrbpyTmg/kiOFVtBZsrF6QSvAZKG4AQ0wg==
X-Received: by 2002:a17:907:3f0d:b0:c52:11d5:d528 with SMTP id a640c23a62f3a-c5211d5d579mr200141966b.39.1796046418277;
        Mon, 30 Nov 2026 05:46:58 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:57 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:22 +0000
Subject: [PATCH v4 08/12] dt-bindings: firmware: qcom,scm: Document
 Halliday SCM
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
Message-Id: <20261130-halliday-dts-v4-8-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1106;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=OQO+LwEeY64jVYcmV4r5bBUUpcSQt6/n4JPVT4Z/sxw=;
 b=2dGOjP0yAnzCub1ul+PEcSVj/RAuvhsNHgVT/nZ7U3g4RAybqURd/nrxS9VgkdglP8rSiT6GB
 gmycYrHLYBMBIxoo0dLXlqAPcAvCVVHmbSKc/duSNRZ5ggmiyPJeRPs
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SCM on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..fb3da66443ed 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -25,6 +25,7 @@ properties:
           - qcom,scm-apq8084
           - qcom,scm-eliza
           - qcom,scm-glymur
+          - qcom,scm-halliday
           - qcom,scm-hawi
           - qcom,scm-ipq4019
           - qcom,scm-ipq5018
@@ -225,6 +226,7 @@ allOf:
             contains:
               enum:
                 - qcom,scm-eliza
+                - qcom,scm-halliday
                 - qcom,scm-hawi
                 - qcom,scm-kaanapali
                 - qcom,scm-maili

-- 
2.55.0

