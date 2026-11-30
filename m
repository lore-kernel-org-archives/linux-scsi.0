Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020095;
	b=N1Chsh5ThQfJBY8rE9SsFBfGYVRMcxvS6rFJbHNP4+g1/pMC4kORc5ySE9OrNIvVdtpx
	 DUB1WZL6Jr3BY3X9SawsFUy9NMYyFaiMN6KZqX5tphw07hZ2k0bNSXDaKKnyEy9es4eLB
	 bBlAHJJlPKlRR7M8EW6Rg2F6j+BJ7EoijUbxmmsmob2/UbZV8SlyUyvIuNMS5n3vS61SS
	 eM8OndfMlyM/W0Sqg6IOD4PRbh+BTUstuEEgQBaEepxjRfXO+76FeJ7MW+Rkepv3QaeFz
	 4RV3+LsmCVITCLBiERH96RfAX7i6WS/+pN1eCycxZCJjDYTKlYf/Mr5jpYZu4PlC4FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V0vDYMZHcjmkCd4tlyGtSufQb8+uuu7BiIIEcHbXuMU=;
	b=OaC8s0QI70fj19bFmLIaWSlTRA1kupigM/u8UJcKpNkTJ9/sAm1J+3IujFCDl/D71PRm
	 NTE4Od+P2Do0X1aW3Lzk7DUr71BVehw3i4wgjpNVxxBSMDSYZnABtspJqM1jNaKs1xp+S
	 y6wEfIYFl5un5WxHnYt34JREZh/eWwDtdbP3ddylPC+ovBzwz52Q9Acu3949RpM5EVn1z
	 N1zjbDyCcQq4s5vGhpeKsEIxyUMjJ5aWaWxiXwax73BLd1RddTbbCAxHiw+2E9qePuHUB
	 oOqWytDDVi1d23RiIRY6GLmdyMT+kLQgoghh/AKBF7XidMI5XtgTlvfQvr0mOoZ0+LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qxnU2Inj;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22122606A320
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 06:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22122606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qxnU2Inj
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91e7af9a67fso61519626d6.2
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 22:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796020094; x=1796624894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V0vDYMZHcjmkCd4tlyGtSufQb8+uuu7BiIIEcHbXuMU=;
        b=qxnU2InjIJqDBpA1r1bQUwZw0K1Kiv1iNwzjKQzqDx9q92QFT22MjgsujUUNg/YaNO
         nLaMzCxuZTyc7RuObqYetFWeGoc3Rsvn5qEpgfhb2b55vj9Nwppza0pTA1e+HVAYQO34
         BVFi4Mnkrzvfj5UGLdV9jyhNoTOYochmlnnZpRKXE0nlQY1m84eUd5MSihq4nwJBi0Z3
         2w/nFT25jBEU9XJRIhpNg/tDlx6Fqbb8nWGhidQokzQ8vcM3vavi/FT0P8IYphgfHSza
         quPOmQz+8F0QN/wLYeUPvAGl9H9ni2kktKZCowywygzXGAxEnvEs7fmGPt995s3FVyUw
         4lnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020094; x=1796624894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0vDYMZHcjmkCd4tlyGtSufQb8+uuu7BiIIEcHbXuMU=;
        b=fQ7TFaOQeGr2pqU9X3OkIiLIOjuHEpyaWTUlDq245dh6eKDV297MNDZNl1ViPxmS3e
         rnepQh2ASiK54qIhGi3lFZWjOcuIyvBAwkI6IxF77Ap0Mc/T3zGW3EXo8u5hvl21yzo2
         872ivHDpGSJGJVZA7+nAOBpKfOYFu7ftDGzsITy5VU0DSAJyw9PE/8sL5OYuC9/5nydk
         f2gK8SZ4mzz/TmPzH5rCUkA0HjvyQSdV5Z79+Li6TIA6ZghGyYwd00lbVfOppYZrPNUT
         xjCkoqtbRVReu/8QufWP2gTj3sUTuefwAudoSklvLL/zztu74ohJGM4SPgUQJ92nGv5s
         7LUw==
X-Forwarded-Encrypted: i=1; AL+hErGz6/EXTclNBinT17FAy+CwM8XpmaSsJuZFlNVBWUF7kwIQCclaq4UdX3I1InKInD8R57AB8PZ5ZU8U@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZKPUw9y3MUOgs+bRBeGq/qbxeHcZrchRcjUORvgJJmg2yWY53
	owbCXveESXOgH3AIpBOtZ14EfMoqx1kAGpDk9+wU96xKEruVC5zkCOhPvpCZVeAisSU=
X-Gm-Gg: AZFdTZeeL183huQYpPl0o+fzpubHzCWNDD2IjzTAB8TcNiysMC4omGlvRPIKfG9EgbM
	wquJcmLB43EOffaDEotoSV3jlnQoGf9SK6ygDk1gReku65nfdoUyqVaLkkZqPH9Ui6mkwlZTDjk
	QLyJDCTehuPVcgxmoFgrNt4YL1RT0A7OUuFV+qI5D/Wqu0XwoNlr4j+Zqsos+US24aFbWYXV+a/
	DMI6dz4+sVUQYg/7Ky4tzMXxGGRMvug07Mi2zggY/DA6cUt7PJsTjHevJWQd8gAEkEWoaPY5SuB
	pcw0rUZOqaRBx3KjECG3YOyPmXsKbK5hm9ZpO/vhQwgnM03YAhD19kkRVt1K0gxZE65BDNEp/90
	PdELvkhUksaYSjMbSm1wWPjvjlxBRuxY7FMbG7ImmocFTVzN9UB7JhnwBGgKL+AiKAINrN2zPKl
	mEOGsJvPZZFJs/m6n/Bg7hE296lUtDCGW2JvEQsyzOUnSYiwzhJ63cxV5FpfLnTZcTogkYSCr7W
	W5zS8A95wnfQdZA8VQSgjeLn3mvBrWiowaMMwK2JmH0ZDRpPrEUEFtDRJ/sgEW/N/NFfrl/G0Ww
	jdwVbTTeJ4bcJ4DJSqD08EV1tAaIAyBiBxcw6iio5CTuk07pgU17Xd9A9XlWc5z1UIZS1iveK+f
	JYw==
X-Received: by 2002:a05:6214:2481:b0:921:91b0:b6b5 with SMTP id 6a1803df08f44-92191b0cc45mr221171426d6.50.1796020093927;
        Sun, 29 Nov 2026 22:28:13 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d2322sm291336806d6.19.2026.11.29.22.28.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:28:13 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes 0/3] scsi: target: iscsi: SNACK Reject and range fixes
Date: Mon, 30 Nov 2026 01:28:09 -0500
Message-ID: <20261130062812.56660-1-bugs@stellman-greene.com>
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
SCSI command and queues the Reject on a separate command without
closing the connection. Patch 2 checks those SNACK ranges without u32
wrap. Patch 3 rejects Status SNACKs for StatSNs the target hasn't sent,
also keeping the connection up. Each patch changes what the initiator
gets in the case it fixes, and each changelog says how.

This series is based on the two patches sent earlier:
https://lore.kernel.org/r/20261129155252.2217-1-bugs@stellman-greene.com
https://lore.kernel.org/r/20261129155252.2217-2-bugs@stellman-greene.com

It was built and tested on mainline bb13fcd7f438 plus both of those
patches, on arm64 QEMU/HVF with generic KASAN, loopback iSCSI, no CHAP
and ERL=1.

Andrew Stellman (3):
  scsi: target: iscsi: Don't drop live command refs on SNACK Reject
  scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
  scsi: target: iscsi: Reject Status SNACKs beyond sent StatSNs

 drivers/target/iscsi/iscsi_target.c       | 21 +++++++++++-----
 drivers/target/iscsi/iscsi_target.h       |  2 ++
 drivers/target/iscsi/iscsi_target_erl1.c  | 30 ++++++++++++++++-------
 drivers/target/iscsi/iscsi_target_erl1.h  |  5 ++--
 drivers/target/iscsi/iscsi_target_login.c |  1 +
 include/target/iscsi/iscsi_target_core.h  |  1 +
 6 files changed, 43 insertions(+), 17 deletions(-)


base-commit: bb13fcd7f4385fdf64340e5561a26bd951bc3d78
prerequisite-patch-id: cbbf444d664c0e0b3ed7d409e5c4a01980edd2e3
prerequisite-patch-id: 55cbe7d67b368dfb73231720b0adf91b4320a423
-- 
2.53.0

