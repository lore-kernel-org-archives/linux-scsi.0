Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316557;
	b=PmiU0z5jht9xMVEJtDY/BcQKHbUZPib7jzFZf1fL0bGke86UgvtWMssMWFsxk4ZYv8IX
	 RSYNwg6sO4ioMU8ZXHdhiMK8W8/1SJLlJRw61YVupK/mCHRziZpT0ckwp95iaa4Ni/ec7
	 PNdJ5fD+GsVTBXujwhCrCrOkqjGMRvwZ0FYrwf3xx9UxmFsAlpiTkHbb+dcy3XEnP1WtA
	 PvrCjVgO0bMLaBVAc+l30JJcNtKl0YR31CIB11ezj0hOMbixl3w6yOxckrk+WVxCXIEbm
	 /eXa9htjVBgnL61nq3gv0L91mwtqpBpb1r8KcMkVEHNJcPj63HSd2Cz4lVbrCP4eQ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=71MfyBiOWh9TLou/gYzmqRe+pJLwKKMKIT7qT1argm0=;
	b=lsQzRQSJ4Tav5M3QdycZDCG+afQMNnYGKWaSK4rnuV76WnT0enEpIxQrQHFZLgw4oah7
	 7dOGUv9+Fl6wMAiUB3A+/fku3sRIwVUU7IKC7sZho0d/PK4SURAWHyoi8lEFc7FXq/Ksd
	 6F21NSyr3ewNZyh0aZzKpgy/CM1YLrgivJe1qnt3Elw5WGzCPsJw+3D80olFd8pEncPkm
	 vljtEobEl0J2Zb8cP6Iy3pJIIogo/Rjg7nwsqD/cPZUkVu1IjgVOAzFghhy2t+KnpbtqW
	 PsnrdsjgsRPZK4JKd1O3oIQqZKgd3um4JOYw2QSTfkrSo//FRU/oSRjJo+ADTK13dFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KEkD7DjB;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE5C606A32C
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 16:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE5C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KEkD7DjB
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92134c4592dso439836d6.0
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 08:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796316556; x=1796921356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=71MfyBiOWh9TLou/gYzmqRe+pJLwKKMKIT7qT1argm0=;
        b=KEkD7DjBnLP8+wwMMZwBax/tB7OGd0NjMzaZalgsmZ85Wxz97ScQ5kiqZAD5kQmfxp
         JSvEztFlrNpAVde9oJX7J3lb572zH9N+Ki82fO+gL31zIZY/yIjmwvKs/JuoO65fecIF
         3C1cfRY9cOH5He5cbvTDx7luqTkS0sgSgYoDljpJ1WJwrP3dfGXrjIllclHZ5x5+QJRi
         maeef3MCcgITF6zdeAEdsWeWyW9NkVQEDWmNNvAHXAaT+wYUuG2DfbyUe2m1LLf4oqRu
         SUXKctOW39IKB4UwxRj1ayGsNrPlTcToXTG/RJNr358pNNGZkhHZdmk0kYeuyPRlDn5S
         4GCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316556; x=1796921356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71MfyBiOWh9TLou/gYzmqRe+pJLwKKMKIT7qT1argm0=;
        b=NF7WxsnhmtkJxhGAE1x+VUbhWwOJy67EM5HVdU056ymFcH6MW/Y2Ck2ZWWOwTNr64+
         80d059kqmVsHwcGdLAYRt52GDqJly4mxpGueOL66RDdOLBS6mr5R3svVmXz+8g6v8t9W
         y5HMl6wdEg2cs2JEJzH6Ry+lbKMc6oISosVdL31/4b4ogPhxVFEPQjkgW3vQSiItOMI2
         alBUz5s/4dgS2lfxrV7oHcRIOZPSodNp6YPEUWW1hlTh0/gITcsq1Mga7t8GqsCC27p6
         jrPie8aUA0SdTNOD9Q4s3Oiu5NrEjTEUpUTBbgaMt2kbgUTB8buQoz1Rvl93wKnzzCXG
         /u4w==
X-Forwarded-Encrypted: i=1; AL+hErFKlFa0eojD6jtOOOJh7AcL+rXQJPyul9CMLxknLWh0PYm6n4dAkc3lGmAuyvy41Kyb3IxsUy8ypV9Y@vger.kernel.org
X-Gm-Message-State: APuU4Z9Jur9dofWvF5R/iJOov+lopQpdaft2Gr8tDQ4HTtiv6s7a6Q5u
	NUp/I81fZwGwlm9sYPBNsD3fIVB+N0PpsMmACV1H88CaiKxPknWEoUlRVIbzDcwXJuI=
X-Gm-Gg: AZFdTZc7XgtJ6WosX0wTS2FWay4TitNpaj6h6yU8zFB4xs70LxIKZ/DBguhzTsEzPeS
	CeNo12/3V/p5n3fZnH5/hhFuoZrdnMkdqqUynAmKWLcw3jvBoLtNev4lGFyZmryWAyzNHDEkiJk
	x7GQ0xeDOaIv28EX+cpcYajMJHUXOLSpjemzOuIjj87YwOyD+2dkWkbXyRbNESQ0cKdLaytqOFe
	VNEUjQeLOvQds05qWIXto5utEPEfaxqdgtkfl5xjSlESsiHtDRBqw/jCe6/ea8pE5QOh+CDXRP9
	iJBPU7cSf+P/16tFJ5oN3UkmHBz4D9yd9mKEc4l5XjJ2ELl9tOLfp9JAYswZPmztFU77WKuyeEK
	aqpwO9oSsNwkkheRSQ0fHaZcdUMrUlKxNmXOL89V3nfxaUUIz8jiovTWMkBGhlfzT7S7JxD2bm7
	vKL0y5v7orVM7BDhc2M8YYLZInLGpyjiL9RVe5hARzH9LSXZQYcHe0ljnEMHCPB2lQZcG5xYf52
	1jigMTkBxXC738yoVOKQArzN5CoSPvaOTpTZORWo+Qa4e2q+FEqwtAgmF3fqBxSC5hoaFnSGdLw
	0U8Fgw853SIQkctm4I50hd/O8WMRHFcD8L7RWH1wkiYf+ef/G6nqgOWJnT1+918mbFzCmftjo1u
	b0w==
X-Received: by 2002:ad4:5d67:0:b0:91f:10c3:1bfc with SMTP id 6a1803df08f44-92134ac6dbemr857810176d6.48.1796316555909;
        Thu, 03 Dec 2026 08:49:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c810:be07:df67:ac94])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b50besm376898666d6.9.2026.12.03.08.49.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:49:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: iscsi: Fix Data SNACK PDU sequence lookup
Date: Thu,  3 Dec 2026 11:49:13 -0500
Message-ID: <20261203164913.83242-1-bugs@stellman-greene.com>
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

With DataSequenceInOrder=Yes and DataPDUInOrder=No,
iscsit_create_recovery_datain_values_datasequenceinorder_yes() sets
cmd->seq_no to the sequence that contains BegRun, but
iscsit_get_pdu_holder_for_seq() treats cmd->seq_no as the sequence after
the one it scans. In a 32-PDU read sent as four bursts, Data SNACKs for
DataSN 7, 15 and 23 got Data-In with the next burst's offset and the
wrong payload, and a Data SNACK with BegRun 31 and RunLength 0 caused a
KASAN slab-out-of-bounds read in iscsit_get_pdu_holder_for_seq(). Set
cmd->seq_no to the following sequence so the retransmitted PDUs are the
ones requested.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with this patch alone on Linux 7.4-rc5 in an arm64 QEMU guest
with KASAN, ERL=1, DataSequenceInOrder=Yes, DataPDUInOrder=No and
MaxBurstLength=4096: Data SNACKs with RunLength 1 and BegRun 0, 7, 8,
15, 16, 23, 24 and 30, and with RunLength 0 and BegRun 7 and 31,
returned the requested PDUs at the requested offsets with the expected
payload and no KASAN report.

Found with Quality Playbook (https://github.com/andrewstellman/quality-playbook) running Claude Opus 5.5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 44b851e4a602..b3b6ec1c28f0 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -196,7 +196,7 @@ int iscsit_create_recovery_datain_values_datasequenceinorder_yes(
 	}
 
 	if (!conn->sess->sess_ops->DataPDUInOrder) {
-		cmd->seq_no = seq_no;
+		cmd->seq_no = seq_no + 1;
 		cmd->pdu_start = pdu_start;
 		cmd->pdu_send_order = data_sn_count;
 	}
-- 
2.53.0

