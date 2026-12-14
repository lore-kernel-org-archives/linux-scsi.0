Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252860;
	b=SpkV7mexbjBpPMBgedrvJ8afK0EDihmIX/lUy7NkvfzACqgbQqlDt5L0b6d6o48bhyTQ
	 CAPoJ4XeaUgQHHZbY8l/Vj6YaQTJ7AxIBYZxdQ3T/IALlkLlrIgg86KhclngcRUC4YNAW
	 YJHmpB3mbPS6MN3eJJtXim+h49yXiSqbi2o9utNA8AMrmTHNn0X+Pxsbe4jQT7F7WY+JX
	 SPr2Upr2zdf7N99RxuW8LTUTGjWW8EP/diVSoG6GhmzGV4W5P02qHb/DTFazh935w1AYZ
	 h/Vy+cwD8+lmbSnw/ynAAWH7f9rNnEf0OAvef/mNpz8NNxPwd99HlU3by3N6mP3GfLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
	b=cEk/7vDkRnxSSdc8AMoCPiwDkfpNwUaqGmoOAFpBib+YDgdFxFuS8YIXR61PCXEXfWSI
	 yTXGnhsdxnvzS4mqB+JEk/gq61ijUOQTsuFMxSjboHji6TYEFOIBJsZX6Knhc5s1zh552
	 5YHixywQzB3DSMs1ueoLF/rCuE1oqzFM6qzpDGGPK82ugKakLzdjPRQ+QX6qvvzk5VPZ5
	 6RKbqwC/VVlsSwZvIfeby91RwePHkUsV6hYmzMVoddLUl+RGOLd1HunNqCRCgeZmAFvOI
	 LvUS8AUNI0WEVFQhZXGzD2prwzrMjte0OjKiJOM/GGMMssJk7XkNIgG4HEnxi97qWOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxZtH8Pt;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89322606A31D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 12:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89322606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxZtH8Pt
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so2157349b3a.2
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 04:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252860; x=1797857660; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
        b=jxZtH8PtEjG5MM4/WvqvXn/PH7jtbWv64Ie3keacuro+HrTxhDh0F7f0NuI7Kx8Xzm
         fUGEJZOF0ZIrlHNQIvhp9lkVBao/CWRqZzq+wNsS1X9SwYWdnqn+++u5GsJ6bO30g8YQ
         hbDty1Vcg1xLrHpmqXx4T/d+bWnwtb5IZ0nYcXBZjt+X0m2VTjF2U7lI1I6dP0/ZBNp6
         4yETuB578a71a35URNB5quRcsYX2L62sdV473r4UOs4Jd6gFwD/TEuWfCpLBwnzcTKw4
         mbFFCcIwLDI22ZpzwvS4iOTDcQlLtXqqR9R1csv7PGw68DR+SvwCVMYj9KB5rTsaITo3
         TXYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252860; x=1797857660;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
        b=DWGc9SobXtFohcR8aQpYjLqixPJXQ+j9Bu6Sgp9dKCUAVAeX9IVGCTHZ6aVN+vZaw0
         aavRbarn34P7/UvnPCgQyhHOpx2S0174yIIWFTR1y86PKWKlc5KmZa1HIygS49671qwl
         g/CzXTgFpAjTIHYENf7vpartJg9FUys2aU8kPRSbw6hxvZh7NiFH2QrK50w1OxQdaZZo
         kzubK/euNTJq4AfWkAtUARcMkUaRlbvsv0C8ZSpNnRHMaxZjhFnQCUMOPX36pF0Q6QXX
         b8xaH5F6kFw2ppO3qrdGrbec5Vym5p8a4TMj8gbsonxCDO67rSrj9lp5VQkMqJvwLGHZ
         1snA==
X-Forwarded-Encrypted: i=1; AL+hErHISLLdYDTjv9l7Cql3qPOo9rIU2paF1VH4qJvkFeBR0zR35ZFaBIKZiLc9WOinFyQJ2sc1+u5xX/s9@vger.kernel.org
X-Gm-Message-State: AB4q+uH5GeTx/GZ7M6wevsGgtKm6V+377BEBn+6bFydf2iVQ4vD5v176
	aLIa6DStCMtckyQx3/kstA+s0AhlWYbWRoV0FPx/KTvXuCZsEk05Djaf
X-Gm-Gg: AZFdTZfyI50q8Ab/nzsB5Zj3vOTovFsx/9CxZNAWCZi+BKccO/09G+FoAvjPlxhL6uJ
	4qs33/uP3DlLPWnchlxvu18+W6+gO/ikNEEzeKS13/YuE7bKg0R4uWyWpjPrQEQrKOlcJE+orNE
	D2mxGIHa/VPEYA8nVuRi5W5yKdTs8v+Jf8JRt0Ew98sNND0VfPlYIMqOCnGepREZH2pAbirni48
	/+oVePnnhGAFs3tlC1S/HZ+UTRUB/QVBnXlg35DzvnQ++0g+mbPAApxPhceF3X4TbRSkdj6TKls
	oASBpoJ1ghgVt5d3lkYoJr0fSg7fzPgacmsPvnghL3zAcOVLw3YwIzJWxSZ4WTzL+oeuoajZQTk
	xidc0ym37r3PsGhjDgkfzV9qN958gQLXxXeAtDYh0jqXTuKbnRDbFE2z4bTwbO1gwKR3xir3Yqo
	rMmyFTb/WY7XPJC/kQq5lKfuodzPgMVgIiIFuuqhaMfWQyf+2DkfEp+fT0Ko4NJ7VozXdjmO00o
	XTMDuwfk6o6R+gURQRgRjhp3okMaWvejvk/dmL8OvBlpp+ArN3lZax8wrc7pvWzgJ5OligdMQG/
	AXeEQ2F22XV1fLt9Q/otV+PgUI8=
X-Received: by 2002:a05:6a00:148c:b0:8e1:e0f2:4f80 with SMTP id d2e1a72fcca58-8e9ea2d50a9mr4463871b3a.43.1797252859751;
        Mon, 14 Dec 2026 04:54:19 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:19 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Subject: [PATCH 0/3] phy: samsung-ufs: Restore PHY state after failed
 power-on
Date: Mon, 14 Dec 2026 21:54:09 +0900
Message-Id: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPLmH2sC/yXMQQqDMBBA0avIrB1IoqTSq4iLGEedQqNkTKmId
 ze2y7f4/wChyCTwLA6I9GHhJWTosgA/uzAR8pANRhmrja5R3FtSmDCNguu8oxsa9Wgqr5y1kKs
 10sjf37Ht/pbUv8hv9wbO8wL+QqnOcwAAAA==
X-Change-ID: 20261214-samsung-ufs-phy-ad80783c0a66
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-phy@lists.infradead.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

The Samsung UFS PHY can leave isolation deasserted after a clock
enable failure and leave clocks enabled after failed calibration.
The PHY core takes no power reference in either case. A subsequent
power-on can also skip calibration if the first attempt timed out.

Unwind the failed power-on and keep the initial calibration state
until all lanes are ready. Preserve the transition back to initial
calibration after a post-HS CDR failure. The last patch simplifies
the state transitions.

---
Chanho Park (3):
      phy: samsung-ufs: Unwind failed PHY power-on
      phy: samsung-ufs: Keep the initial calibration state on failure
      phy: samsung-ufs: Simplify calibration state transitions

 drivers/phy/samsung/phy-samsung-ufs.c | 46 ++++++++++++-----------------------
 1 file changed, 15 insertions(+), 31 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261214-samsung-ufs-phy-ad80783c0a66

Best regards,
--  
Chanho Park <parkch98@gmail.com>

