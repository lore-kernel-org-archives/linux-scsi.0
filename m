Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363271;
	b=s8td18dFiyD3VKoSs2weZ5jPo/tpYVW7QMGE/XeWJ1a23hOu6GJcTAJLaYEiSz3CWEfp
	 iVccr/Rpe0GagZZQeE1LQx9qBhXwY/U5J81zfPtVEX+RDbQeOrViFcbQYaxQ8SixCMdFV
	 0dwghlj4WBkzoc/Q/79kc2CPVszACbK/ctFGM9cisuNU1CptQC82A5gLheC1zKwqWBYFz
	 keSVZ2yiC5sK7U/j06eKhoePlXoREr6PhZBZUaqXCkeFV099/j1Dev5AEtnAE8xJZGgHA
	 Wb0JqwfXKTocFQ8X4ka0BmV0ltE6+N3O8a/nIWFODCu+bjOHFKfYvfikiF7YOQxBRzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=07JnPhaIV9EA54qyRY4RkRKLb1+jDSQbz3+Pj7vOsxk=;
	b=VqSC1T2yoWnwtJ7twzBpz5o9cBiWTP1tzJwMlfDyz+HWRuBKUttUPBsFzn/eHF/XmBmI
	 TvIJEBpFUmtn7U2FwQyGCE2zoQBacR3QiQFs1SeeeO6RZSN5WivqXcLa9jp+9eZKRggjJ
	 footCHKu3k0WrjfoMjxXDxbMi4VE7RnISexIqQ5kt8CdYLA+eQrbX7FgWyn610r9KUcy3
	 TysLlH7RidzZyvMzdFX9bW3i5s0lGnPDFidVloxe6w6nIi4OoKXqIniMGTvVJnHpFt78M
	 a9ZMHSAky4BoFS2ccHZ9Cj/ba0j1Xh76VN1YSRKyYcgMYF32D9LPIQpJJTOI0YslCHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gQUJbcNX;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62ED606A32C
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 05:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gQUJbcNX
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f269e335eso64700385a.3
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 21:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363270; x=1796968070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=07JnPhaIV9EA54qyRY4RkRKLb1+jDSQbz3+Pj7vOsxk=;
        b=gQUJbcNXdsxMzKvb7sQYONbfAJXky+BHwaTXjip9VZhWGgeSpcV+e+tPCF+gI8tFh6
         RciXcycVgk6eI8OxFY+F7mby24gGSE5pbVpFtdExE2/htri7+8W8ib5t/Xvf9H00ql0R
         pMlhkEXinUzO8TJGOtWaNRynA24yLgWlqbgsngFtdb+nFyXs87x9jyCbmaPtC4lJ76QD
         PPIPKFazOK0M4DvKfEphAtE03fJ7fT2i+aN2NVg/aTF8CBER4rCyZmmVQQB2qPQTppU5
         Bh7OpWn5cLDBmsunuWrDKsFL+zFaJMt4ndOs2vZASmmro4SQ3qVnbipF4xYXMMmIBI9+
         Wyyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363270; x=1796968070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07JnPhaIV9EA54qyRY4RkRKLb1+jDSQbz3+Pj7vOsxk=;
        b=MKvAtCKSxzZjKWbQKz69GQkT3EX8lvylv1TuLnprGx1R1W1/xnVSOSKTQJMQOjbDAr
         PsM3gtGMrqoYrrGUSb6z4hu02pZbotDpugsplrHu9+LRXQHXa0UIQ+Ta7s/LAmDvtoQ2
         6zaTGQlDOh3c6hAbsnqDbUuZ/ArkrPN9u41sWeHmLW7Wa6nQ4F8yAGzuioJcRkS9wp5r
         VL4PxOvHlN/lW7BLwMuzc2jIewJ5lWU3r0b/q5/RM7spWJI6QvH7lnP+RoqfFEC5u6Uu
         ps8xdCGZgwDTN670L3uQ1TNePIyHl7RW2PKddaD3jK1Q3mHg3bBT+DIfE5u2EeJR5U2e
         G9sg==
X-Forwarded-Encrypted: i=1; AL+hErE8NXLPeiDIa37qptzJa1MDpZQOkz40X/MY0gFH7xnjikz9bGZtkCUd0mMGOBb3xGWNwUsabQXZZmnA@vger.kernel.org
X-Gm-Message-State: APuU4Z92nFs7KwAojX8eLcwMg8i0qpzbxGnPy0JpcfW03SUgLiAyYFpZ
	TzLTjJZtzWCrrBusVc6Sp8Z2D1RJshi/RBNtxIu6Ds1eazlTk/95Pc2cC8GQEZ5ImSc=
X-Gm-Gg: AZFdTZeE1xm8rfN6OFz8xfGRDxvsjVD7J7KRjBwDCv+RHKcCbEv5sJ8XMlfIbsqsA9M
	f+UpASmWxNrBp3XSNP1iNw0qaTc9n5B1R1x6P3qLAhJjHnSPdFnaAJaxSg+rm2F1X5xbYhslCgA
	Zx+p3hhlp7HoqXgcfbDUo1VoZqJvpMcL67Ti8ZQWHOmlQexhmhYG5uQkMxETN36sBU0mXPUh37a
	GRw6CgOQ3ns5Lg7syaO+TqbBf3ujPPofV1yGC/a6yX146IDbw8rKkfROzuInJ+dRaguvI4Zr3Le
	R4sZRCmHY/yU8Dsvy61A/+ARZ4qtQBmpNsAbEgyt6olamR8h5npJvx/0NDNRrUMQG5etRVtA7hL
	CzbzqwwozZaTYdwAa9eUdDaWvoqFtwkr8ePCE5/KHJlstqZIKlDPkt3U/UAyF3DKpditM0+h4gx
	PnXFyqNNNqvlyH+i/MEdRtgmdiiUcu8Gkyu7hMmSMxkRXOc8Jjtf3gcMBXhqIz2amd1ScO5flwl
	Q6Jd9IkDQCDRq8Bd4YJrJcO+wX7L1wBicLBhLJricD6Gm5RIscWFvvKlaCOHnl5tqPpJfNDJP4s
	zN9uOwV9OjwBRdZ0Ki5QBLQ5mQOBaNMGuqW4S6wDYgQCvOeZIMuDuf7S5vT45o5aCxcOdi1iniM
	=
X-Received: by 2002:a05:620a:2714:b0:949:5fa1:4e5d with SMTP id af79cd13be357-94a82f119afmr138289485a.64.1796363269657;
        Thu, 03 Dec 2026 21:47:49 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627a5sm14788926d6.10.2026.12.03.21.47.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:49 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 scsi-fixes 0/3] scsi: target: iscsi: SNACK Reject and range fixes
Date: Fri,  4 Dec 2026 00:47:45 -0500
Message-ID: <20261204054748.45560-1-bugs@stellman-greene.com>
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

v3: 1/3 allocates keep-connection Rejects without sleeping, after the
Sashiko review of v2; 2/3 and 3/3 are unchanged.
v2: https://lore.kernel.org/r/20261202165734.51018-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-1-bugs@stellman-greene.com

Andrew Stellman (3):
  scsi: target: iscsi: Don't drop live command refs on SNACK Reject
  scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
  scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs

 drivers/target/iscsi/iscsi_target.c      | 27 +++++++---
 drivers/target/iscsi/iscsi_target.h      |  2 +
 drivers/target/iscsi/iscsi_target_erl1.c | 74 +++++++++++++-----------
 drivers/target/iscsi/iscsi_target_erl1.h |  5 +-
 drivers/target/iscsi/iscsi_target_nego.c |  2 +
 5 files changed, 68 insertions(+), 42 deletions(-)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

