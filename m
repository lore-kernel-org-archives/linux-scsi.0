Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409803;
	b=yeM13KzjrIdKjT0EnrlodR9lwn9KyFft+eCbUEkZYuK8J8H0ylU6+8E9g30uFEXXDy06
	 oUVpDr2febJGUDlN2SjwAe9F/5jNeRmyLQE19DBzEawImwjkdkRj/eu09EmzMc0D07zp/
	 R6oQHysD1kxoyJn5ss7rhJojmCF/r0Rt7TXaKcviysLfPkqzcY7fX+F9fEIOMwvREz7FH
	 xV92TEkvV4fW5eqh7/zJkJForZcFVLsCEeLtKHVKTt3rUsuibuJ68YeOjaRnbrBHqrjj7
	 o2zFso4l/r1nXz+rudsSDb0lsYgxaICxZSlE8BtGNx+cHBAFJrFb+IGKU56/0zsyk8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+1enUhwk5Jl8rRfKboqH6TjlC5cO6RPjthaPv/g8SIE=;
	b=hxI+boAV0rVz/kPoFBeWHghqpisuV6lUsO96EWCypcxclsSWu/0kybPeFhhs8DPoti0x
	 F069Iz5Xn4ptlo5R/S0APkddsKDHi5YNMPOYq+sRy3wD4HYCPQNH5dXIB6NbYNOV5k79l
	 hM4rtzTzjB9GCASXCm3peVHigQuVUkKKQ/CVrya6TI6BAUFasl3I3FFHcNPjzaYnp8oXz
	 mZWfqsthoXNh8VFAKAxJz7DZmEiSY5IR0xwDcgJF7yN5bguyjk6/pl7ZYGBa22Q/rQ/Nh
	 PkjDeKxFlrjc4iRnQ8u/RmOEpXrSB8S1Kjtx7Fof7SU9xzPkrkzSvXO7RMMWMsR8lkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tm9D2Hwr;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F022606A332
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 18:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F022606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tm9D2Hwr
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55bd96affd2so29834951cf.1
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 10:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409802; x=1797014602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+1enUhwk5Jl8rRfKboqH6TjlC5cO6RPjthaPv/g8SIE=;
        b=tm9D2HwrfWbzTlTffj/aVJEyKtjitrk2G6m88S61rWOn9ERjMBUqIqXfrTJiJv53M3
         wUw1OM9rj9SejYwIsfwXMYDmTBRI1uGmdw6z7mROHsV5jwYRovePOy0pDX6bcvpi8bW8
         mA7cdhgWH9A0pPDCllWu6lLhiRtGlfXXBHQHxzDYEOCMmvXtUlOauEMsTVsC4QnxKeVZ
         xmI0oi+sQSd+8q1jtYvNzWtxRLuTmjC1hGJCPfZokP8JP1zfObadr310C7PDGTUTixa0
         mMUHkFJUIlzU+H85pBxSNQhmT7wVUV2OFz3DoNGD+FN+s0e3YuUDYZAtuTjIRcvibXs8
         dT5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409802; x=1797014602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+1enUhwk5Jl8rRfKboqH6TjlC5cO6RPjthaPv/g8SIE=;
        b=HVjvwSSn3hTU9cg4fXB2UtiSce5xwUEOAvvs8x0HfB00kgGK3HWGXL+v2Sh9sl7Bo7
         A8uzGx+6sVdy/8qslCOuaAWT5XwmzoQiASG0t2PL7A8ImVX4VuRbfW4/Pr/IDJe4C0k6
         ZGEdTPG4XGSElF0FqDFbCNdSuCXpks1FOJ1NVNx6IfE+BA0Cdgx2WdSkdkxg0wRPbtnc
         xhzJ4RjAn9gvSqmQ+6AaJaXflMeujQaaSuhzpb0KAfijdokqFfpbIJPm+Jp9IRYWyDFi
         /qcWP+1qNv8Ro4iJcB+Y/QdzRa3A1S/LUxhIiENzZLMpJuszt2M39y8Rbl8cHhqQ8hf1
         JFag==
X-Forwarded-Encrypted: i=1; AL+hErEfjhaAsbFnjo0yaWDMyMEq4Lavelb6VcCc05rCkGZhNg2G8wAtoqOXs3Rya+m0zlcnVEXCm0vWQVCO@vger.kernel.org
X-Gm-Message-State: APuU4Z+tkpf0fqDjFKwcF0S+WDwdnDQzb4mk5kUtYSlmRRqt6bUxR8/8
	LMNJE7VQ7EZ+b8tVKuLi03KNtkSmaWtSB3y4v7+v38xCdmEDRQbY/kOmjEsAsQbO2mQ=
X-Gm-Gg: AZFdTZdMyae6F0roPylLmgb98S8UO/b0DpbmqhWDIxIavBfFsx9CGccbvbhEtvLinfV
	hSnK59+SzCl/qa4RjDOJZj9IBGHkKYl0/0vxrJD6M2a2Z5yWKydn9RI023yPqvOzNKfu6v5asIk
	ReCAe1vrw2ByhxdbdYZPTsJmB4C78gchBN8qua2Gn9hO+8EO9uuC4TF6YSlHro317SqS0oDxIke
	uzvTMITvjjW34RfR9YNJbARw1nR807vlYYQkrdoD+i0YaxjoyD5c4C7bzg/abZzX/8cHDcbAM39
	ZY9qXlkfqdFMoIR/1hDiUJ0q9DbNT6/vBDKY3nVmt1T5+YhTue1M4g9fd5go7J/EsJ4nK735IML
	vzxjvB/gNm6mCTStuvowQZGqVojMasP5W3RsJ+2Jh4vnC8ZfWvzyY1PWZQI9mOU0SjDaVcwWehH
	/HbAsUBOwCgSrsBmQD/rWQBDMaerprDDn9QZLBwSwIvfRLRKzuNa+qwV7CJ8+c8l5SS9UCjlwMb
	ch1Py60PQVK245LCW718yfxrMXxEP1L8WVLvO51tunlAR5wsztW2IhmwTL+Bl1Bn3nmpMEKfrE5
	A1lG3fNcf0rLH73+P2iV21mJNK1EL8v6yTKuQTrVCOG+Elhqi3gZ4h6JlkfPtYuvu22UgyqbVfL
	7DqrrB2lAzy1tcV7jO23j
X-Received: by 2002:a05:622a:2506:b0:536:54b3:157 with SMTP id d75a77b69052e-55e282d789fmr99447141cf.26.1796409801672;
        Fri, 04 Dec 2026 10:43:21 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm26838331cf.4.2026.12.04.10.43.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:21 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v4 scsi-fixes 0/3] scsi: target: iscsi: SNACK Reject and range fixes
Date: Fri,  4 Dec 2026 13:43:17 -0500
Message-ID: <20261204184320.71059-1-bugs@stellman-greene.com>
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

Patch 1 queues invalid Data and R2T SNACK Rejects on a separate command
and closes the connection as before. Patch 2 checks their ranges
without u32 wrap. Patch 3 bounds Status SNACKs to sent, unacknowledged
StatSNs and closes on invalid ranges.

The series applies to Linux 7.4-rc5 after this two-patch prerequisite:
https://lore.kernel.org/r/20261202164950.49838-1-bugs@stellman-greene.com

Ziheng Wei's patch also holds cmd_lock while queueing in
iscsit_handle_status_snack(), so it overlaps with 3/3:
https://lore.kernel.org/all/20261130103511.1384218-1-zihengw03@163.com/

---
v4: Drop the keep-connection path after Sashiko's v3 review.
v3: https://lore.kernel.org/r/20261204054748.45560-1-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-1-bugs@stellman-greene.com

Andrew Stellman (3):
  scsi: target: iscsi: Don't drop live command refs on SNACK Reject
  scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
  scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs

 drivers/target/iscsi/iscsi_target.c      |  5 +-
 drivers/target/iscsi/iscsi_target_erl1.c | 74 +++++++++++++-----------
 drivers/target/iscsi/iscsi_target_erl1.h |  5 +-
 drivers/target/iscsi/iscsi_target_nego.c |  2 +
 4 files changed, 50 insertions(+), 36 deletions(-)

