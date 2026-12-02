Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255485;
	b=SaKSt6VT3mHm3BzKyoWH0bwz6lUGR4sy0NIPc0TafFbOCdktMSzv8+bpgB7QQK9Wh5cy
	 s+QH2B5xyrfiHb6nDMbSN8CLqvXar5IVjPQJnh59h9NYL5cw4bn1rTbnFFAqeuWsnO6ot
	 sk28QGtzahwwTRPeE7yoQUKhEs37iBSjtOe+G4aHzc+siEaoSsh79VQfrKRLCJ9zR6i66
	 Gpda1O0voIVura/eXwPeM68fDkPiHUVX3BOvrVgJAjfyUvGqt4PiQLHYf/3BI/WQ6LY7c
	 5UnLBw3t9uQmp46wpQ51TAvWR7UIlokbSYXx8McF6dLvABftpg+rnT2Dh9gQ7v3lsSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tCG+hJQXpQe2J6Q83jicOe2XczHrPH11onv1HeKAqLs=;
	b=iSQQaa/fEU3YuOvtC8R4RKodJ0y9tLqw7F1VkrA/h186IXAt2NBjKHGNT7yGESg9j59l
	 ONZ3iaVNXreUiYiEmkZ5Zc2C6McDlnmf4zPM4QKBgMIw6RuCuKuYf2Bh9Nr0P8BfXqvkE
	 81wouswbDIc5gf1fyBry2HxVSYJN8PFswf0ae1uQ06uZLTuCNuTr6+N0sT1gYxC0kf3mE
	 mzcAdHIEa95z48nSEn6mqULCc9r/qnukf+B3IJ9Q7/mRVMGNwOTXAHJXFfBZHtju1yV/x
	 dn7TFNP5n2gDrEXOrP4FbusJTBcHSZRH8z0mepMFtUzihd3GuVHLmG7MOYV9iMq0RyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kAkUwbyC;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A51606A322
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 23:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A51606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kAkUwbyC
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3adfb744fa6so11643941fa.2
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 15:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796255483; x=1796860283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tCG+hJQXpQe2J6Q83jicOe2XczHrPH11onv1HeKAqLs=;
        b=kAkUwbyCKuc+MAQlLqELCPRoWS/odrg0V6GlHOj4/Xs5NAbsMhNnpH2k3HjE7sbtHX
         vy1yKsMFa1MdCXf2+4IlBliexTE3rvB0/8gqC6k5FzR11/5D90UA3sU4QnVEKMWYt5kl
         Stma69g1D2R38ysZe37OflLc7oUP5vxmajnoMRo2SGGC4eihmyjguz9SysRgpOeIzbHW
         EM4oU+cJvEYz/mF1nqSkjuw43y6G+oquGaQYi/MHOs5KQZAaYUt47x9AyadEB/NGx0s3
         L2kOQstUvE1CTvz5yz9Ch6aK8jeve3qJkHhJ+5199VC0qwC8wncJk3f6yxWUf/VYZbQ6
         JrNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255483; x=1796860283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCG+hJQXpQe2J6Q83jicOe2XczHrPH11onv1HeKAqLs=;
        b=JMXZ7NFDgNYw4kMAkvU+NdLeogGgZmbbr62w37nkbgSgLaq/v987k7agipZ9yycM9e
         eKvRqvMoZfIDJtDj60o5nnXOZXCG2x0gtYvpttrcWP71dOik9qUnCjNkJEucjaTUa2bN
         QBL3+RJoLJyNUz1Lu6gRkjiRi7z3mfglZRycCAZxUMzIaB9Uz4iATqdwQWITKxrhsH6P
         lSSmcEWV/CtGn56xkvOYBnZCNLzb+MufTRkftfOJvtAtDPEALUis5b4xXtwTgQt+kDbu
         l/XA1YKYrgF0NUX17ZhmCXL3RfHoiTNc91KTEDo6hMYA6HSfMscXCp09o4GU1v88glQV
         DNFA==
X-Forwarded-Encrypted: i=1; AL+hErHUIH0Aba5Qbo8Px4UFZNzDnZ8akFVKYZApfjWSNNhsqG6OBOErhY9uUv/Uokd/qKCUpLmAEX08QZ2O@vger.kernel.org
X-Gm-Message-State: APuU4Z/o8UCslmwC+H59mMKQ2DNFSpbMthuXVzQ5kqYWPn43JLxy2WDl
	hQqCNtOGsvT4xM2gKTMpg7XV/Oj1UAI7u9KEFkLHrPnvIj3Rfw3hLGXAY7dTM+3DAuk=
X-Gm-Gg: AZFdTZeJ6ya/kc/5hBGZSFLDHeOVbk5a+s76AUpHt9J5wR0FiehHGCNCRwqb7S9z1ph
	bsLRAZcu3/USs1Hs9NR5pisXtmzHDxF1SH6yJRxrV0S3O5RRubPlaGfbDyo1wWcRD+hRLANIh2S
	ez8IhSJOkpTjtsIXt/SQGxGulSP+/AmkrBZuB49tZR7ZCZ6mAw7v+cPVQWw87Mpmq7vefQ+oYbp
	v9tLPhRx5djOz9K97k1CX8d6UT22Gn+7bLg1mr4joLRgHVbxLe8f4+7V3JI2nK0q9yQ8p9O2zdF
	BQ9yO5QDh72In2PNJlzoz19qF2BCnwogpf6pcUPtzypRI5GqwmjjpsKhosdCtqsY1oq53IubO7r
	PQUQmrxRRMm0lo5DSgI3O97DUNQuprHtPWjN4iItrKi8DcmNvsiyZKV5HCRHwCfz0HrzPc4+/Fo
	O7ntbznDJ26A1A7xtkOLeuZuTjuOdjHjGdSR1WchqiIKxuzh/SDR2YxnoNa1WMjxuLLBJQcqZZC
	RNVhu5NE8pm6wRd8SJdr02FbJugz/FpIvBIhiWj2NWZSi8UcDZURW+F9ALoGhtw8cPm6kHptRjl
	3eEbkokrtrp9lXBiss/sNxP2ib5+eoSEHRYVMeUgTc5mlHiqPAy4ObC9r+b9SK6j4ZmSmg==
X-Received: by 2002:a05:6512:3991:b0:5c3:3a8b:9e9 with SMTP id 2adb3069b0e04-5c37b3181f3mr5787e87.4.1796255482758;
        Wed, 02 Dec 2026 15:51:22 -0800 (PST)
Received: from thyme (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf332c9sm10148888e87.7.2026.12.02.15.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:51:22 -0800 (PST)
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 0/3] scsi: ufs: core: Fix hibern8 and clock gating state handling
Date: Thu,  3 Dec 2026 01:51:10 +0200
Message-ID: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
X-Mailer: git-send-email 2.53.0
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

The UFS core can lose track of the link and clock gating states when a
W-LUN resume fails or when the host is runtime suspended with an active
link. On SM8650 this led to a PHY calibration failure on host reset,
needless UIC errors and stalls of 8 to 11 seconds after every runtime
suspend.

The three fixes are independent of each other and can be applied in any
order:
* set CLKS_ON when ufshcd_gate_work() keeps the clocks on,
* enter hibern8 in ufshcd_gate_work() only on an active link,
* enter hibern8 before ufshcd_suspend() gates the clocks of an active
  link on hosts with UFSHCD_CAP_HIBERN8_WITH_CLK_GATING.

The problems were found during the UFS stress testing on SM8650 (runtime
PM level matrix, LU resets during writes, fatal error injection with
the W-LUN runtime suspended).

Vladimir Zapolskiy (3):
  scsi: ufs: core: Set CLKS_ON when ufshcd_gate_work() keeps clocks on
  scsi: ufs: core: Enter hibern8 in ufshcd_gate_work() only on an active link
  scsi: ufs: core: Enter hibern8 before ufshcd_suspend() gates the clocks

 drivers/ufs/core/ufshcd.c | 31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

-- 
2.53.0

