Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035054;
	b=yYFQ7vXP/FXWvU9CwvQkT+Vc6fV+j11um7A1P10dTmOofYJ8jwnqlywrXaNRnnuitOcN
	 VOX4de5vDhNAXMaoetjT3Vj1XoFRCMM9zUoyhnS3Y4kRzuaRuCwyMGmjshc6oerwYMjxM
	 LLUrtyaRGFjVH0kLHKwYczr+lNv43IwiNbYKQ88IpPaI6rVvROals+0w9BviKBerBtF26
	 BjUBnuTeOTMKcWzrku+N+YvEulva+ZtziOKSyZv5/5Hd5kQ3sAoBUChI0KFvtXjH7JBrl
	 vw4vQz/h45Faw8z+K7ndOWPl6WXzb//2B4nr8fmLkVMWraHNeZN3O/yIyXRENeOjXGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
	b=gusxwg0X3TChnsZkvTTxihICwrqTbieEb/mPSmE4/LwRAAfeq2qFf4AkY8FBIne3OPR/
	 QrqipS4si7MSwb4AsBLynYZW0NYEg8rnCMoO2cNmhHZVYfbXFO5uttW6VdHt8AfxsXs4D
	 AhQIKkHRQFgDDBXnUthx1qXZyovLzPQT176maqkcOHt2fpS+RnhMBmwuud9ElpWvohVqX
	 cxJE3Y6/KPxSoknSw+ssMh0MCzG1E+dmYrfnCAnAc32YFIiDDcsBQPGY9Z6ozUn7HGa8j
	 dT3Q49VJNsx+ZGwowx8+RbzCGPPYia+6JKIRdREi6CY4BBwsPCqRhYQ0PD5tZat9bzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B129D606A6A8
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 10:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B129D606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so92762355e9.2
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 02:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035052; x=1796639852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=BYI+omzHkVFM/G5Z64YbRQFULtQJ3Mcwr13+yvEctRTDcKHZNnh+FYP2jhnw3ATwXT
         BiDYHImI/DCrx8EM5T5fSw9anqoP8s7HFa8OhzRuA/IM60VhQe5LBa7jSREPTnnmQbKS
         MpTTs3Edqfh6tpQtQEjtH6ux8IEvf9NtSCv/4p+03zzpUo2scb6w6OY9sSqD855kvvK4
         6oRtsIYA9QR+bbF3oDXdqhyyFvhv2LSL8+t1OK7xHpk/WLF2X9h9nR10MNwRKo3qhg6X
         lUK5zy9asGEH4zXqdCPsSZ7c8sel0Y48GICv17O5Z9Q0RjaP2BLHyfGGflFcwdgpZ3W+
         QnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035052; x=1796639852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=ReZVGxxpvGsOTRwUsP0dZXvLNM/11f3ulO3d/5ytuTWp/CnxkK6tluC5LhHyVG5DY4
         No6gj1CkEUNetgZFMikcywa+Ze9nyMdwgv4m8WOmOg8Z6UlebBdq4Kgl5mQrrk2bo6g8
         zClytWyKq+eMN2+rs+81oJ6qtPVb4IBXBv+68tUE5SAJtbg2vmSsk35KqL0KGFA1kpgu
         OKe5ouevybt8/JPyMAmIPrydfXUTZ+nzdi1teg9WG81YZm3r02kI6YJLR5CUybh7dWVm
         IAMMOkNjtcWJNqRXwhCCGQckbCl9TfVQwq8EoZn7yBGqE9Z5dTE9pD2PUrQRiek9LDpO
         j0Ow==
X-Forwarded-Encrypted: i=1; AL+hErEA07I4mgw3qXLlCP3rI+CFX3ai6mQ2MjRF/3yKLp/gw99d6tmf99vutcfzoNHm2P4ZXCG8k1EAf/1h@vger.kernel.org
X-Gm-Message-State: APuU4Z+KO9ka+qt78UTd169CEzZeBmurhT8nx64016UhBxZO2TyXbfEp
	LgdMN0McYDp0TZsxN67u5yQDe3Vg/gUxy6BtxM77pqkVaERwx8rxl/5O
X-Gm-Gg: AZFdTZcjik72pmUmVIiI7pS9Jdj6GAtSa+rF34rX5fbIGnp3FjObwRfdov8FR+V1iN5
	uW0fpp7vs+5caG6krDxSNqm8Py3k0FGiVQIx5lqGOHZXE4YqcwbuAvAU5sxS82loFhzMck8mYZM
	459rqAv1Ie4F1dmwG77sAmBr3gaOHG7TYpQkUrnwNVz+vL+5fme8wqtjEb5UqlzufPiFCtI/pCt
	s7NOOUchDXPHRLYbiEI7YCmpEyhGyl0nFUPv3jyDwyF+WVMgPxmfGe2leD/6CjVYmmJF23C3dJ6
	0yNngNhj0bsv2mM6YG+J+CmMoulPXaG49N8d+sNj56eUHuqeFVVMh+bVs2oDOCQAkHk6TXIjrdY
	EKuHf/9y/vSweXRHqSk/n2RFqs2nYXXBOLplh6LZsRE+JcwkRKn4c1BsEE2d9ZAtFIe9C90MmIw
	EX4Y7esYpOvcCYwlW5j/JkfEo+nm+KF3jow/IfjfmTOuiG4FhJfICiFW8fvxRXFmllORmcKO2GL
	Ex/dFN9waq0JYiWidrUMKKzEzWiJCTCH9ru/H2ZiUO0dRUXoXL+2Cl0eyqkTS6v3FEpyckpVqHv
	PFBJVErGTrZclwKDtQSGU0/UtvM=
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr750895615e9.10.1796035051785;
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm578500775e9.5.2026.11.30.02.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Mon, 30 Nov 2026 10:37:15 +0000
Message-ID: <20261130103715.791471-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com> <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com> <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com> <20261127231445.3623202-1-lightofmysoul@gmail.com> <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
> Do we know if all of these revisions shipped in production?

1. The vendor firmware has r00-r22 and r25 devicetree overlays.
   The bootloader selects the highest one that is not above
   the board id.
2. My headset was bought very early. Its board id is 24, so r22 is
   selected.
3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
   about half a year after the headset release.

So, I assume that only two versions of the headset were sold: the
initial one with the Sony panels (rev22 overlay) and rev25 with the
Samsung panels. I do not have a rev25 headset to confirm it.

Best regards,
Stanislav
