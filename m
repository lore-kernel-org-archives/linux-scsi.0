Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046389;
	b=F+Il70TjP49aXuML4O5LvWoMO+i0W8ydmaZBUU+O92RWVj30+3Zs/OgZ6440bs60Cnat
	 jwTW3E9oWjlj5aCao3ZENrSt6OURqt4H3WFUDU8ULUrohkze74JG2WHwslMKtLjtjhnUx
	 BzjKuHx9j7IYP7ZexL39EYxB1Gg4xzIQXoDIqNzoBeCaE/elmkbIyH2c6a2GplU1vUjpe
	 GRKDhJrlQDcjLxrpxd1uXpCA666XpdgOtoszIZp5fNb6czq3TOUjC7PZLGbNWynOcciMd
	 l4nyFrtHLBlU+OLxebPAeYIJ0ipxPw8+uyaVKcAgpsKxPaQggbnQDn9piZF6a5ZbtwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
	b=Cw6gxi6qIXWa3HU3A/wilihLGOayk1fuPGGFruyBANrkYoM5aPDXdLysgJby+86pCemf
	 5PJKGFOTXdyy0Sc9WMSpRPko/ngkbza9AXwPDWr2uIZ4NWhA4wrsyMfQWlDw+l2kwfWST
	 LBS7YT+fWZSGQi6tIglIwysBo/uRtggnx0in9esgP/tM28U4SGlCqtPYYcJy0HZ7YY7Fo
	 eIXjJZSyQJ5un3b8HEi/voWn0RdsUkmmof5WC/H6AjZsZ3a3Ugd7bSdVB88RmuZX9AEwH
	 kNint0htz7RDfalSL1pYdVgL35DXzNj1V5its1zh9U2PoWskJpQaHON+c5OyOScoH7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QyYs7/zJ";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF67606A68D
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF67606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyYs7/zJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so95484855e9.1
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046387; x=1796651187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=QyYs7/zJHMyLQMp+LKAWIUiqwqm7YpQ3szrCbqcWdUeM3yMhQtrUQdGTIq1ys/QXlv
         xD5Wf41LHexgOtzDS0ty870ih8FRUFMGqmElqdXgRzhUq0TzCqo37UWPtLsnSTINibFz
         q4jbTEKqHXM6tPKN3Pm+M4Kg/yUTPwYnhdi6o1QzxL42SYMrJDAddYoyPJWbfgW2+yDX
         G4yREFcd0UruEPBX3T5gdDKijDbigNEYjW0LUDUfzaScJ6ZBEbREQfJ8GYEi/3MpICvb
         eJNlkgpdKrMEgcGHBMyhvxGnx0pFc6uv+F9jX55S3zraCX+lnU9pdvRPOkDpo9CETKsz
         DHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046387; x=1796651187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=pgo/JsAmfD5wCvFAsvhsgo3SUnjLMo9mix319c9InAlNZGefsMFI6x28YKg35YnbA/
         Udlo2KVuASSqL0dWXKTvyW+ONUXSJumbqQOJlvqCDxG1jTSZc4rG8TfRqXzPcGBPlUgW
         EwaQKF1qp/jyWoAGFeJzCKMO2U4G/h/+WwdbmakVlQoHyEfJdDHqSeJ+ABaoCnMJXzlc
         xqJZOninL8QkkeBFBzrPDGkUervyK/NxDdq0bA9Mf1D5X0dAIgrxwE7VE/p+Cat41ImO
         KqgHYToo+P6Jk9TM2+BBEmesOHC4gxUG2MSpo4JStGaOd8DkEKo9dvOK1pDIeAOoqGI4
         s48A==
X-Forwarded-Encrypted: i=1; AL+hErHfmQOcvKvrUfn2M3vJU6orXf256CtWj+MVBUN7IHGeJbB3FKlXfOAZjJmvCV8jPmqKZ2yJmA8pl+jd@vger.kernel.org
X-Gm-Message-State: APuU4Z+lO1Uyb+OWSVAh5DswuT1avLFuOnqyECkSiyaljh2kav7pNVty
	YGmAytUiZmc9G488q7VGgfJGISOK0Gxhcsl3ji41BGo0qsJTDLpDcLIf
X-Gm-Gg: AZFdTZeypQWhIpWzdoCB7MjE+7/dPHRBj3xbgG5f/ei5RhR7WnfFdoecn/x84FdC6KJ
	b3syFIF3B/F9su9U4uPs7vghETiPhV+VzfjHWSVFxdQvw5ouSrpZRzSjcJ0kUNnvyGWf3sOdzvX
	RvUsN1whSjBBdnIJbRGaTllo4uEH/SPRcESdZiICCOcbVi1q1Ln0HpKqpG3+HRyIcfii9abN9AO
	caahGETnPMbjhv56+1jRydiRwQv0hrcLSlH2Mf9H7BDTbyYcFSgx0TADSTjcjQr74zPyg3ltE1f
	OgQvzSddnYze36aEvWaQlqt5iYA2Q4aD+X0SbvaLtYEfo6v5yoe3p5hjDPt1M+pyNPw+XZdRZzr
	aTWR+a1Zk/P4qJPZHtljhrhDImvCsH+NxjF8H1YyWcH59OoVRIZHcpuDaHoYAq+r/hR9AZg5c1V
	68EJfR0fb56DHNhu+bf/bRxBJzf5GL/xQnXWuKbOhXMJfMM/Jhs41JGFzLK7VPoIUkCrrBrX+Ro
	Kqm9DFt0p/voP/gZMuWscyWULzTt53W6LtvvhC2KRlNt+9bUSBDSorjgtwOAs3DMDaQ64odXVdQ
	FZ/lWkB3Vzyt3/19B0pMSPvvJ+/qvv4oHCoJMQ==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr695890895e9.24.1796046387490;
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:15 +0000
Subject: [PATCH v4 01/12] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261130-halliday-dts-v4-1-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TIEe9N/cyAzKgpuoZBtDZhrBfZnBIMsVZBId/jMf7sU=;
 b=rEZ5A5Jk5Y9C0QCucITkftTgHHuBiyDror+kWFc+JuROQgIjqiU2Tg8C1IW9iSHBqIcPc5aWs
 qJBrw/KbYMgAMRWpV7z1bXEpS+hLB9XOboXJ2MSae4WOU45Mb7gbYiG
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.55.0

