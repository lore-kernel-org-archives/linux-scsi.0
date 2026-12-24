Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.195.37.255
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105457;
	b=28LHMakQccLdAAC21mYdTSF4kcagThKIeeHqDeUwrUn6C5CU3nJXwm91Zs8FyhOCOdDi
	 WFIdsbtFdX7rPsKrQC3RMdxQFFNIPTRU5N095w/7fIDpfqOjkj1wpyVWVwgkjydioeKNG
	 8lOK43WFXIROhRjabBuOvHP5O/0tERPZNPPPQffc2uT+tfLeGi1TDjXdhOKHg3fuWgK/I
	 z3uImEZ79uF4yj+t+Yb3geHv8303nG0KaWXqK7BTiUYVpan5FoA20dGLrC/uKK62Gpghq
	 ZhsseN32Ps2L717mAFAMJW33c1WREnZOPivJtlBln47fUFUYB4Jc0jPFxmcb6bSLImw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105457;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=suyAK8gngSbwIkj1Y4Y7ARL3UQP0DZ5Gq4zraBG1dn0=;
	b=F7EBKu43E+5W7UlmasaGQ4DLfflvG9eTXHM8aUEW7Enhs9AX9JKtz7JUEmPZa8j18zdd
	 aFqf44Lk/puYjx380YzqMTOD4bLU07+hDzMP0MHrZtU/ykpipunexuHbr+RYushhcxKVl
	 ZRHMgEGdz1byMB2wGB1ew6v1LJNgrlFYslLgpfk1NkYCEUQ0GgZxE71M2ABp1QHJGoI2b
	 5rLaU61qwzWVBoLfthfob36aCtF+15/R0FI665c4Rk+jbVzXyvVYIwpW42MucdevYrkrk
	 9RBQ3v74iCFDLDK2WXx9HZFc4px31jcD0RxHkZGh1xsbstewYCccvUUJiJlHrULsEWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dreschner.net;
	spf=pass smtp.mailfrom=dreschner.net;
	dkim=pass header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=Jsds9z+p;
	arc=none smtp.remote-ip=159.195.37.255
Received: from server-g12.dreschner.net (server-g12.dreschner.net [159.195.37.255])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52CE606A31A;
	Thu, 24 Dec 2026 09:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C52CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dreschner.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dreschner.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=Jsds9z+p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dreschner.net;
	s=202602; t=1798105454;
	bh=aLiC5g8NhdPy5GYmLyAfNR1E/29L3iLlBTD2qAxOvjc=;
	h=From:To:Cc:Subject:Date:From;
	b=Jsds9z+pdILCHjd6mZf9G+992OYyAAZbSIq+FJnMENn9pnnj0pCszXi61RII5aXih
	 ixetqSl+ClDeTtz8BV+rk29fyFFu4LOvNBekuJyCGfCjGiJz3+AfSemEuhVPsi1tHC
	 vqsp9Yt9UQEmLym/+mZWqXa22VNkymcUOoG8fpd8tg5PqDjbjKyZ/7vamJZvtGLyE6
	 QXss7q05QPwObBX3HTc3nIXZA/+CMj6PhmrqKxRXheUSuiZ3Pj6PDqDePwO4W3t4c5
	 GbT8GXafXHoe8ZoBTde8wu0HpSXB9CLqxYS8sfWT89JwROPQWiDKE6oS3s3Bfo0q6R
	 qFBHADOJ6KtfxsiD3xVc4OGPfL64gk2pgXgcwD8XWay41CyrMWnqO2nATBRDOYnrmS
	 wUzGbdHqe2q1gzJXPkTLouyBnSQXnHRFAbFijqmOJDRDETmYFCTQB5dUZcwpe6UhVd
	 6p19vLeiwMnmo5ErfcrRmXU8i9WSM2YEhRSEm9yZZBjwv4NKu9E0ntZz/WR43SgWCw
	 5FwmBERzEUdXx4WSRRWMFBqEwac/6zm6P82suPwhKoZY7NfXxluByoUbrsEb4/8cyO
	 2nB21lfh1geQLdKp3dUueEDOrLRxOy3p28csnC6EcnEA6I1SVfGt550cZZWBseCQRD
	 lEZ7YJKuQQulW4sL+POYbCpo=
Received: from tuxedo.lan.heidelberg.dreschner.net (p5dc2d0f4.dip0.t-ipconnect.de [93.194.208.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by server-g12.dreschner.net (Postfix) with ESMTPSA id B874E5F7C9;
	Thu, 24 Dec 2026 10:44:14 +0100 (CET)
From: David Dreschner <kernel-2026@dreschner.net>
To: dlemoal@kernel.org,
	cassel@kernel.org
Cc: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	linux-ide@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Dreschner <kernel-2026@dreschner.net>
Subject: [PATCH v2 0/2] ata: libata-scsi: avoid stalls when switching between PMP links
Date: Thu, 24 Dec 2026 10:44:04 +0100
Message-ID: <20261224094406.3659364-1-kernel-2026@dreschner.net>
X-Mailer: git-send-email 2.56.1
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

Behind a port multiplier with command-based switching, these patches run
the queues of the waiting devices when the port becomes idle.

"blk-mq: release driver tags of requests that were not dispatched" [1]
should go in first. It fixes a stall of 6 s or longer. Under load with
three devices, I saw it only with these patches, but it can be forced
without them as well.

Changes since v1 (RFC):
 - A new SCSI function runs the queue. It is safe during device removal:
   with a widened race window, KASAN found a use-after-free without its
   q_usage_counter reference, and nothing with it.
 - ata_for_each_link() replaces the manual loop. Unlike I wrote earlier, it
   still wakes all other links, not only the one that reserved the port.
 - The changelog describes the drawback for small commands.

Tested only in a VM with a simulated port multiplier, KASAN and lockdep,
including link errors, hot unplug, lost commands, and AHCI without a port
multiplier. With two devices, v2 is as fast as v1 there. The SSD numbers in
patch 2 are from v1, and "my v2" in my earlier mail was an older draft.

Known limit, as in v1: with three or more busy devices, one can miss its
turn several times.

Not tested: sata_sil24, sata_mv and the PATA drivers that return
ATA_DEFER_PORT. The new return value applies to them as well.

I ran the tests of v1 on my server. Claude Code (claude-opus-5-5 and
claude-opus-5-6) wrote the patches and ran the VM tests.

[1] https://lore.kernel.org/r/20261224094135.3646592-1-kernel-2026@dreschner.net

David Dreschner (2):
  scsi: core: Add scsi_device_run_queue()
  ata: libata-scsi: avoid stalls when switching between PMP links

 drivers/ata/libata-scsi.c  | 44 +++++++++++++++++++++++++++++++++++---
 drivers/scsi/scsi_lib.c    | 26 ++++++++++++++++++++++
 include/linux/libata.h     |  1 +
 include/scsi/scsi_device.h |  1 +
 4 files changed, 69 insertions(+), 3 deletions(-)


base-commit: 83264369f1ff6e6ae52d2fe3e9dda6d34a003b5d
-- 
2.56.1

