Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749089;
	b=wp3aIURfeyLl6VsztPiUv9+zkMNsS2t5vJpOgc1nBJ5RpXmuLBbXUL9wt8UmenrOWPdn
	 4/ZKQPPeTZ0JGPkGRWFoC1FWB/NGFO1mS6/LnCUrjtLkQNmmDwbNyx0bL6q3E1zLmSNSv
	 I5gD93HByL3C9MMTwkzYHRi+iC+K2afkpqqp8DtCmL3kjVL7VSeGS5/KlbTG4KgIyVYU4
	 nAYossyqFOThBwWvOLVMiROiG/OnYs+lOx0Sqfj37W+JKjM2A5ECS9B8iUa/a24B/QjXw
	 V07yuvpoHem77NbGn7E0/wv3LiWGfTvCo8K+HekCoVMhMiW7w5zzzl+mRZAn+cXq4vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tscOoJl7+wJaz8U4Dlqt2MCEB5eZI/X5BKK0e5g34Uw=;
	b=dRjS6yNqzVkCEBB6v2J1ON1BH8hST2BVpERJkqtzUJO8JA6TaxHQ1OibXOEFzeytWeN3
	 lE/0TXX74K9vwhAeLjmFXREUlPpDahzJCKmjolm51RGQxj82gDC7guQkDLyGcstuyqz7N
	 h7OdHgCVfKM/k1irpL1rF7HkazlNBe9W0IJSsF+6Sgtl7MpITT+dc0aBRfKlEby4AALHs
	 qBnVh79SQMzp7qMRPfCpT7lpZF30MKxX/OZPMpYauto+LpVC1pjD+YUqL9+ZLUEuTtusF
	 3zTD0CGDWHXRHgcTvVg2WRYSUccpmievyzAnpwRxRvYQ1uFCPvDjwcN5+xeZSBF9zmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5nDqlFj;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D97E606A683
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 20:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D97E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5nDqlFj
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so9892014eec.1
        for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 12:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749087; x=1799353887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tscOoJl7+wJaz8U4Dlqt2MCEB5eZI/X5BKK0e5g34Uw=;
        b=Y5nDqlFjr9XpOsDA1c1J9xAmYRWSXL9PnUwAGkGoJJJmM21jlJfSj4FChMjBcdqbhO
         iAZ5moNNdERTYb+zzkOV68M+/DqEZJNh2/sOdQ5oOVC9M24OE8nPmltQziec0utr8qZ5
         HYPqIYzgQZZPl2i1aLQh0ELQQ5hHTZjNfoCEZUU7C7dm7ybb2tQyO98/W39nKcQmw09J
         XJtChDFQHpo94noGixzdr3ByctgFyv7WSO4/GrAhoF5OvIK+B49xmnfF+dovaDfsl52l
         f2eGR8ZgWnvFno3s7tmbOFqj9oI1ocydeWShQmoG5NfSKO1qGNdAcIcdvecJIRV6FKpv
         xOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749087; x=1799353887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tscOoJl7+wJaz8U4Dlqt2MCEB5eZI/X5BKK0e5g34Uw=;
        b=s0SZBipzajLMJ6pPTKCvtGM8uCMmOVl3TkpPJSnHDPXoF/OYYYvKY12P5gVvIQjfT7
         W7gs4hzue1XHjAKJ1SvGUA8oi8VLrIcRn8HrAW6+Ei0VY40cmdUpzco2M+91+jaAqO9F
         Z4jgcjQ/xmFYA9JJ2hRCU1/tn8PgnA3tqvtuvR15Q4zd/JOmE300Ms6m0Wub571AEiRZ
         UhYsUrz1KNbBjxDKYoDUI0KKxasg+BJJ4GhuDaOYdVYUjH8MRr8KCU+ZIRdyDuoUwBkQ
         /eCKmLQp/i499r9r6UcUKKNb08JaRtoRz9LYvMHoabcVSvWV0WrOQbM8Q/n3L+IdRZIM
         +SdQ==
X-Gm-Message-State: AB4q+uE+PX0QU8nJLwJclANqHRSGDZAtej25MHoLm0EQQYIq6PNUHBlv
	I/JtFor1vs57iUqlB1QGs5RVCdMxoH0XshXHzVw9+K0H6Q6UdT4rs8dG
X-Gm-Gg: AZFdTZc67DOYTz/wc67M1qPl1KGQXnORysl5lgXhOx0pgROTFd/PfySvk0EH9f0rpHA
	6OzlWBJVs76ynqxEkqgBtjwhpJeBvGoMdXm7rn5jff8IMewgQ8uV4UwGyuwA5/Rn8IVmutCAsva
	iFyXDNqQg3sxUixAed36BsB9v/mIva3CBy9cHdOD6BxCD0yxenitYHEXAS9Skd3KjSHpmVig44x
	f0Dc0WOPu6Ldd+ipxH0PbpCuvADMLOSE3cu3mMJGZ5CVXTG/bRaUXsdHNNfNHcg4n/xMYKZqAVd
	poXnEUJDcP/StrhhkV9IQZiaO4QajFtOrjxgrUX0CoKRtQsVU0QDW54riyNqOT/UOdESEBPsiz0
	1j/BrwD/lZ125jlK1bRmztRfGljFI/mhsc/EAzYthLU6J+EXRyAA+MLZ6JEWDhgEbJ0KOcLq6ss
	RanHlOUCzrfnlnM8TcFDtUpClVnu0AXfqI032LoUIzcqGw6yAIeZXTEtNo5JonYwRo0jNBikHDq
	J86vFfWYw6O86GOKYDivpgraokOl19597HlXMYy3LvpO2qeRd+G/Xw6DAiAhHtxi35UeZ+vkEjE
	d/FjHfe5KBOZ0fqATHXia2p2jNCWTP8v7jTw
X-Received: by 2002:a05:7301:2f98:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38b278cfbf5mr43477420eec.13.1798749087292;
        Thu, 31 Dec 2026 12:31:27 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm118949161eec.4.2026.12.31.12.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Bodo Stroesser <bostroesser@gmail.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: tcmu: hold a reference while on timedout list
Date: Fri,  1 Jan 2027 04:31:22 +0800
Message-ID: <20261231203122.3228400-1-0xbeac@gmail.com>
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

check_timedout_devices() removes a device from timed_out_udevs and drops
the list lock before taking udev->cmdr_lock.  A concurrent
tcmu_dev_kref_release() can see an empty timedout_entry and free udev
before check_timedout_devices() locks cmdr_lock.

Take a reference when adding udev to the timedout list and drop it after
check_timedout_devices() is done with the device.

Fixes: 488ebe4c355f ("tcmu: move expired command completion to unmap thread")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/target/target_core_user.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
index 481b16f..71f0fdc 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1554,8 +1554,10 @@ static void tcmu_check_expired_queue_cmd(struct tcmu_cmd *cmd)
 static void tcmu_device_timedout(struct tcmu_dev *udev)
 {
 	spin_lock(&timed_out_udevs_lock);
-	if (list_empty(&udev->timedout_entry))
+	if (list_empty(&udev->timedout_entry)) {
+		kref_get(&udev->kref);
 		list_add_tail(&udev->timedout_entry, &timed_out_udevs);
+	}
 	spin_unlock(&timed_out_udevs_lock);
 
 	schedule_delayed_work(&tcmu_unmap_work, 0);
@@ -3312,6 +3314,8 @@ static void check_timedout_devices(void)
 
 		mutex_unlock(&udev->cmdr_lock);
 
+		kref_put(&udev->kref, tcmu_dev_kref_release);
+
 		spin_lock_bh(&timed_out_udevs_lock);
 	}
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

