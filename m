Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574762;
	b=PV7JjFAggnxO7ScFfH16FMP/nvjPSUe3Ioai41+lG8asbeB8ZQ2FgEUo9EnsCJ3bGxnE
	 ZMhAstNWSGVp3To3Iprtarn+Df6jb5WF/GFC8q4zGh0NfqRe7EuC3TzGZbkhUh/2WLYoN
	 ScmagE1Frd0pDaT+th9L0bxWRdN+spOwbQnfB3B0CoWyLmII+JF0sf+rjJ6hPlo0Yyrtj
	 a349eimfJXNPYMCs+OYOlLkkrdto119vRrWTG1xVDP9noZ2tCb0+V34riGJ2uBn53KgMJ
	 znS0p0fef3X8iWETOe56z/ei8P0gStr0lc4tycBcz4SqS+8UpsSdIm+hjDSGvM2k8ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wUqudgRzq9082Vu49QorBqb0FjVXGiynRDA7Y8LZDjU=;
	b=Vo7N4p51gVTjt51H6jZerZzxs+BmawUxQdIQKYhRyRfZ57SXXQMmv0VYPxnA6JgbhHtG
	 IfSHrCm9IGkarwqiivH36EVz8/mI7TA6+jPLBCjx+SrD1YU1OcY6ufzuL9GfWeq8yQkpm
	 sSKBjFW6OdGyANCJyfvwanE395Pz68291DPXCobyYcCUZTXQT39Vd62kqJwzR1rJ/au0A
	 qTjR6cSVLqE63uobDwpIsJO3w0g7uxKyXG+xopfV/U+Fs6zIMckPG6ogdwQXUqLrndcIq
	 jtsIGwcUKCC5pUjQJiG39rMFLVI1OiittMBxBPyO8nyso7+CqScsX5pjkGrWNG1jN6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CNs6BR+A;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD08606A321
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 16:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD08606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CNs6BR+A
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91e8a05ec5aso30636756d6.1
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 08:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796574761; x=1797179561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUqudgRzq9082Vu49QorBqb0FjVXGiynRDA7Y8LZDjU=;
        b=CNs6BR+Aoo1R0BX3SEC1+bsm/uXLr3Quf1AaHXLRGbQ0qe8E2URVHJtdLXmB1amEuP
         oinMH8PWq0Zk36xBPsCWdpEmzeuqmHKlATSKbko6Xtw4vMuuGmaWKgKusAjaiHWnS53C
         S3MJroVWcUNNGUrkYJF9KCZT6ZT9TZFfl9wvbUC89LVzVSkXcLZj+CTPkwY06vinPX6t
         C7L+KY5BT7t8tt99uywfDZyu/Kn0Gb1sVejqNE6XhHlXyuTXR4uHQ+j+GIFFyR0GTKvt
         PHo24CUtkBtb8movuVA4tLvpSxizYD5OPl8qeCz8FJK6tsunlMkKZs46Dkhr+5W+05JU
         Z+ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574761; x=1797179561;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wUqudgRzq9082Vu49QorBqb0FjVXGiynRDA7Y8LZDjU=;
        b=WDZDSqxZGWRsDKjo/B0Xr/aIck/k1N86Zkire5LsdxkXZe1LKT6JRfzPJTHXhI67YR
         RvFWVBIhxnQo53kQov4NrNtfzSvWsI20Y2fNNCA6xKqW0idg8jygR/HHXL6Q6rD87keI
         A35GulIXMawChi9ngWnVELYuFEVxS66l3d4Z3P9TzpkVVs2ipxPM5rig6epcuE/ROEDY
         4NerCvfA5EZADP/252DoQmVC/JEnihUhitwaRxP3ypka3uWG8A7KXkhCSjpt3A6kEY5L
         qiInjcASjaU69fgxfRyTr575Fa6utgy3AZJakRu2nJ9C2VsjP1x+CpOoawcg1yxveMDT
         +Bwg==
X-Forwarded-Encrypted: i=1; AL+hErHyqVZnsqaXbfo3WTrtSBtwKNesPWqmc/xzL1JRSfMf3rAbzX+VH62Est7oNp2FyhRKRf5OttGpE2UI@vger.kernel.org
X-Gm-Message-State: AB4q+uHRJVnL9W0NhJAPAXl9acrRzpKqfqO4BLfdsYFp6KIWnMXmYJV5
	eYvUrQMnTcEPmbzwaw2oabOCCJ9XJg1F7LGVO90HD506TDDQA/H0ZVxFJaRiC4zFEWEUwQVmaAP
	09QPNNf0=
X-Gm-Gg: AZFdTZc/RzBkKLNEJlhEOYUlPGWRDYoEy1lg+KkynI5VX7W6/NXQOD1Q58S2nVTKmaP
	O/NkX29prxSs7kfoG1Y9Wgo6tLUaDgSRbI48FbQc4p0JNupGGuyetmho0hxHkHKXY7ds8gBrTfr
	nyreh9hE0fLVlgYmbAJHfnipnnyEonNVEC7Q7xKnqcap6gUKVLmAITo4O0zVueXjSPVC4l5S32q
	Up//vvPiC83jG3LgvypsB90VicclEEvbgC2EvBfROfOdYwOni8UajCJ72rvozhpJ3rIMiIDcN4M
	Hnzzot5iwtrzAPYmUMjZNq9PlbHMnISTd0RzdmJxxDjyM1XFElNzsVq7V5MDFpVYM27qvxNsYyO
	C3uYeFHzrQGeamibHYvVGN+MMXrayNS/crH543MumZPUQSCCHZQGuVwTVDIhbukbTvcyfHww7nS
	141AIAzcQbdytoo3K/PWjsfO9l/3IVeU23/goqZOOb0FKRnbTcbFeJDOtqQMEaP5SlKiAfa54B1
	FxZiHTVcVBbYEdQV7JgXCcm69SfNebJcwaKUwMOGzhn4kG4dTSk1bYE3a6yBP88zZqyzkzssRPT
	G7mTeyMVwO+IAb0JucY/VVSuHaX0UGbkqO3zs4RViUTe3Q1Oew6ztWdcm4FFqdbunDTTEkHsgZl
	06g==
X-Received: by 2002:ad4:5dc6:0:b0:91f:1b5:c9ab with SMTP id 6a1803df08f44-921e2467841mr126086766d6.23.1796574761135;
        Sun, 06 Dec 2026 08:32:41 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a0a9:e75f:a076:a29c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057db21sm70843306d6.18.2026.12.06.08.32.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 08:32:40 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v5 scsi-fixes 0/3] scsi: target: iscsi: SNACK Reject and range fixes
Date: Sun,  6 Dec 2026 11:32:36 -0500
Message-ID: <20261206163240.88044-1-bugs@stellman-greene.com>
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
v5: changes 3/3 only.
v4: https://lore.kernel.org/r/20261204184320.71059-1-bugs@stellman-greene.com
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

