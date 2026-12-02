Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230656;
	b=gGZJf/iu0Nn1dYuJ01UvIRQjxf9M1iOcwlchDpYEJ0psHQXFTSIMmSbnRWkWfQ8+0smW
	 hZfI19KibbByc6jZlwobZOqLIA9wtEfOTOgKwyCpVOAh1Ma0Sea5MI+ZQqjAEnrj2WvuN
	 YVCplZssiy1LyHGsTp0QmH6AW/3UcmV8ADiexn+Eg6WAL94OkbConQzjp1KKisUeloUfb
	 fYnjcE0oKeQH/AmIR7J9OAAhOUpkbTQCAU5x5oCVQ1/eTiu24aGp421CZj6OIuUkyTaaY
	 H4oc+sPamUtpZHffokSYNfo4GlKmJxiy7xpcoE6MUf2wQnmBcH9MLxZOhlLFRB98ioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JaH513XCfHIzh5PJPrI3DkBbcS/2X0Kb0aTb4fa4eLg=;
	b=PZlj3GtevlhM4aUzZEg0pKfSPS7eQ59UDM013vlO7uTEMRqtym9QhRxoop33GT/DegKu
	 QiWVmR6Ar8H5DAA64/5/trJ2qmm6NAIw2I/2UYEDXIxeEZyjITzb8RIhXgqzx/L6cE8Ue
	 6ehNjRhBDbqyWM973Dkykeld4w7t7VCG8/w+wPwhYLkJ4G1CfjfTVsfRfZbj5c65s56bF
	 uXRB2b2qrMJzxaK6VwsnYnaR/l4D4VzAgu9sMzjFQG9E8FY/Xx9Lb54xFNFcWJVoZ7+wJ
	 Af7UjA5A3W8iWOmy8/YdFrla7C2mdPLEDnrvgf0no0ZDEtOB3AaODPkRGvXaTOk0FwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jpGAWqiY;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304D3606A339
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 16:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304D3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jpGAWqiY
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9495f083657so1412437585a.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 08:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230655; x=1796835455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaH513XCfHIzh5PJPrI3DkBbcS/2X0Kb0aTb4fa4eLg=;
        b=jpGAWqiYqUw7L6ZpEjk5Sa2GtBECw7dcw7YhNVPuzwKB3NntzB3miSkPF4tDC9/nWf
         9hByEBznHDQP+QlUsEV1hiY4U2K6xDNXMtJdPFX+Kr1j77rLtTVkLZKMkZ9IxR6RG3Yj
         lL1s+lVT5A17p36+bbKKRwyNpqbBsV+WhKtx/eOTP15Aw7vIrtZ5N2WqYu+FYYGRQp48
         vJqbEmpuOoj+j0fE9ghp8lB0kiB7sopuiinsrM7V+K1n2n02jgGpr1pnqqYJSbJ0B46p
         mJxoVSEPWPtdxOil4bNi5hB1ACoe6PgwDV84+Y2HkhA4nffQdP9xvYrZetEgI7gLdS1F
         3j/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230655; x=1796835455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaH513XCfHIzh5PJPrI3DkBbcS/2X0Kb0aTb4fa4eLg=;
        b=hyXj/xRtrpd9KvLB9XfSwW4lq1bDx4pTEZwQWQkl9pj9LoKkqoSu5nmUo1xJ9NMNez
         cZo2nXnPzgPDE+ZM/BEkvXphB2epeBdn1w44mLOY12mSrTREXXSqZerDfHsFqTiYfQZr
         riaplitucqPpvIVQLkklDDAXZeMNDclegv9sXEiMRI3GsZMHDodYNiXWZSq2MZvCio3L
         gEv7tJOV4y1ghPKGC4bOPA5Z2QbtLLgbuH2vJgi+SEWgHDPKwrCeNVAfSb/KtiXq+uX9
         Fqke1QdFMzxI6sVkgvKg4VU80ibXh3hP+GIEk35xqkXipBsEgn40JUaBDWjia7q6dXPr
         mXog==
X-Forwarded-Encrypted: i=1; AL+hErE+192RuNs/wjmdbHEYBvUiijOfqcqGNhv0wQNd7odpwjBsVNOEifTxvalMtp0nd8pegTVb3p7ETkcI@vger.kernel.org
X-Gm-Message-State: APuU4Z8OiERIb3la2upLo1N/x+xCxt5Mvt8O4OtRMGGRazwZeGtj9Kh9
	Eh5aF17kWmxHzRk3MoCRFUh61rFOB+tiEJ7Jleemc05LgXLRnehKwwG3vKVkTU7Q3iI=
X-Gm-Gg: AZFdTZfbgcSvxA0auMeF7KiIwCAp1rzG7yuvPyVmTw7WkKpT6fNvbx/+fV6O0g5FwAs
	bZNujiOMkArbffSYp8GNTjF2RmK5TFJu1NqJRSynQpbf5LMb//j+eEf1HBnEXbSth1aEDfrDfov
	ER/q+xJ2Org2T1kydTmh7KOL9uOuq6HEsPQo+2XdLfxQpG7R++AyKOBsiil2gM+eQfonqmApJDi
	mRWrDUPI895uz6llBKUGvOEJNQR/kvR0E9KLVtzt6GnGkpjlcZA1s96ejburSa6h9AYhicwf1RA
	pR3WHdjSX28HA7SAg/Fl4vWL8q7sn7Fg/qYSEjSWtL3L+toGpgwC3b9+QroRI1XOId4dUFJTzB7
	dB6Jf04LHcQe+GZsLYYJeEsj4MKDrnW4wvZHLhnb6n4O71jC1EM5czLEl4r3bNhvlD7yOBEBc4K
	e+iv+IzWQHWzGp050VqCQbesmPyvjN+9xJW0ICSKkXmCArUiuVv92946q26i/z+dut21ceYzlwk
	fCiNdZWEyJi2HcvF9Q7qd/HebdYRC1iqMpWs5f742IBUTnuhiU8jujdvRFTNz5z4rPMk5XGz8RV
	10NE1k+/Pps/ureDvN+emsZG0y7lKcOT/wUcYuGTNELpM8Sod2Qr+djEj5DUr7iZst6oMSOGSYp
	t
X-Received: by 2002:a05:620a:2687:b0:93f:34c9:9248 with SMTP id af79cd13be357-949ba9b6de4mr7900910085a.22.1796230655208;
        Wed, 02 Dec 2026 08:57:35 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm3127063085a.36.2026.12.02.08.57.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:57:34 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 scsi-fixes 0/3] scsi: target: iscsi: SNACK Reject and range fixes
Date: Wed,  2 Dec 2026 11:57:31 -0500
Message-ID: <20261202165734.51018-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

Patch 1 stops the Data and R2T SNACK handlers from rejecting the live
SCSI command and keeps the connection up. Patch 2 checks those ranges
without u32 wrap. Patch 3 limits Status SNACKs to StatSNs that were
sent and not yet acknowledged.

The series applies to Linux 7.4-rc5 after this two-patch series:
https://lore.kernel.org/r/20261202164950.49838-1-bugs@stellman-greene.com

Ziheng Wei's patch also holds cmd_lock while queueing in
iscsit_handle_status_snack(), so it overlaps with 3/3:
https://lore.kernel.org/all/20261130103511.1384218-1-zihengw03@163.com/

v2: 3/3 is rewritten after the Sashiko review of v1 3/3.
v1: https://lore.kernel.org/r/20261130062812.56660-1-bugs@stellman-greene.com

Andrew Stellman (3):
  scsi: target: iscsi: Don't drop live command refs on SNACK Reject
  scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
  scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs

 drivers/target/iscsi/iscsi_target.c      | 24 ++++++--
 drivers/target/iscsi/iscsi_target.h      |  2 +
 drivers/target/iscsi/iscsi_target_erl1.c | 74 +++++++++++++-----------
 drivers/target/iscsi/iscsi_target_erl1.h |  5 +-
 drivers/target/iscsi/iscsi_target_nego.c |  2 +
 5 files changed, 66 insertions(+), 41 deletions(-)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

