Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829831;
	b=k0bPDWuEWYUCAUFccqRcBOn1Ga4sl+MlWCukF3M0V5f5X1EDcs8PTwEvSuLg4A4Sfu7P
	 Nvn95tb/VeNb8ynLGtAKDwfMWcs6iBXWSqHb7J7GTgV0T+7ASVB1ubUpVCUWV3NfQ8i0S
	 tENzHdc8v4ADWzlJtmp1gNbUzq8MLv/qCexJ+Dvu9JVfLUU0Rm8o15pFbO8inmH62KOrb
	 ARhfPiNDAOVWhfoQh0jCFxRD2sd8e5aVjO0d7a/JRZq5RYbHlHM87mMCo7VMi9lomuMv4
	 ZUzKuVhShf+cbk+BIz/vp6gDkHORyD59/vKxZSzKVJwToaDMLt8e25E7HLGQa9zB46g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829831;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=tdLuk5ItupK26PTDxhRY0bHxPxOOZw9dUlyyFAoa0yg=;
	b=3oAjgxdZamIezBoZnCdNjprSoOEDsVIHzxnInAhnOrjxJrRpJuiJIXHLPI94z2hh/SHn
	 VWXqiLR30eoBGarj80mq1CQ2OkvQVjrPtPsYd2eDOj2MxCqb7/jSDxdC7yhRqxQvbg3Xb
	 6nlDcl1/gH3QK1Pk+zSHYgbEwwobvGP42KQoGg2ijXmvqZ4zxJOHhJzF1OXfdO1i+cv06
	 WlrL7YmdRpS1Nm8cE6zFMo912dFNneMKcIqluEBndnPP9ikQx7QOsIqWQPgdwRvyMif6b
	 Fq5d2BgRuOJBkosE95zVJisctUJLIuITQxMH8u8KmPCqOOZV28dDdIsnT0uYXtjt1/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VclhaTv+;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1818606A697;
	Mon, 21 Dec 2026 05:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1818606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VclhaTv+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=tdLuk5ItupK26PTDxhRY0bHxPxOOZw9dUlyyFAoa0yg=;
	b=VclhaTv+fNoul1QUmEoSEZuO5jdfLR4w9hdRxB5zPST5velhbJqWI5xjIqrMNM
	6KXs32nGBSipshMd1vsvEhJkY2MN4lvjvIWagEhh6ZUYXnTTBfF/7sVfPlrIweQl
	Yl7ix6BWv7E+vJtJR7h8kpvAyPTC9lGhYKhyQYnG/Utt4=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgA3LBe_tChrALeKAA--.53569S2;
	Mon, 21 Dec 2026 13:10:23 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wC3ct25tChrL9MaAQ--.51439S4;
	Mon, 21 Dec 2026 13:10:22 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Hannes Reinecke <hare@suse.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: fcoe: call fcoe_dev_cleanup() outside fcoe_config_mutex
 in fcoe_exit()
Date: Mon, 21 Dec 2026 13:10:06 +0800
Message-ID: <179782980660.186134.3606305206271049265@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgA3LBe_tChrALeKAA--.53569S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7AF1xXr4rGr13AryDCF43trb_yoW8ZFWUpw
	4UG3WYkFW0q3W8CayUWw1Uury8Was7GayUJryxXa45uF4kAFyYvrZ7KFyavF48Grn5JryU
	tF1vq34S9F18Ar7anT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB2b7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUbR6wDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYICGsn9OUblgAAsX

fcoe_exit() acquires fcoe_config_mutex and then calls fcoe_dev_cleanup(),
which calls unregister_netdevice_notifier(&fcoe_notifier).
unregister_netdevice_notifier() takes rtnl_lock() and synchronously
replays NETDEV_UNREGISTER notifications into fcoe_device_notification()
for any active net_device still present in fcoe_hostlist.  On
NETDEV_UNREGISTER, fcoe_device_notification() calls
mutex_lock(&fcoe_config_mutex), resulting in an immediate self-deadlock
during module unload.

Move fcoe_dev_cleanup() before mutex_lock(&fcoe_config_mutex) in
fcoe_exit() so replayed NETDEV_UNREGISTER events can acquire
fcoe_config_mutex and tear down active FCoE interfaces cleanly, while
any remaining entries in fcoe_hostlist are still drained afterwards.

Fixes: 7eccdf005b2f ("scsi: fcoe: open-code fcoe_destroy_work() for NETDEV_UNREGISTER")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/scsi/fcoe/fcoe.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/fcoe/fcoe.c b/drivers/scsi/fcoe/fcoe.c
index a2cf65fac2970..f7cf5546a3aa6 100644
--- a/drivers/scsi/fcoe/fcoe.c
+++ b/drivers/scsi/fcoe/fcoe.c
@@ -2492,10 +2492,10 @@ static void __exit fcoe_exit(void)
 	struct fcoe_port *port;
 	unsigned int cpu;
 
-	mutex_lock(&fcoe_config_mutex);
-
 	fcoe_dev_cleanup();
 
+	mutex_lock(&fcoe_config_mutex);
+
 	/* releases the associated fcoe hosts */
 	rtnl_lock();
 	list_for_each_entry_safe(fcoe, tmp, &fcoe_hostlist, list) {

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

