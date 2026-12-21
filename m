Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857794;
	b=QjBTr+A1VlpARNX301T0neqxJ5W1xxym/CjfaIMRnBcds3r3TcW45L2Ts16t+c/J3SOe
	 LfFJqyveVQXpsnMsrF+lGoaSAxEYijx/bkZqoQzAPl8pBwbZ3JSofVFwTK1eyattnOm0F
	 ZhYrt6rNWCM6A/J4IaEDWzn+XdAHkUnWVqrHpFrPn9HRU284TuvrIeygtFKJLrzfr92AH
	 sYOz10WomL/e8UqfSzIOuD8rF7Q/+OLSMmhlLKMQKVREEjS0BYIKckWu4ahSJSnjbznoJ
	 H8OKg3lT5bHeP1Qy4TgNVtJzbK63Txxwg1/CF4R6+hxKDOc76GviJl7hsHYO45lOlSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857794;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NIAGN9tBOlc58b7Oe6MMCVqLgLMUZEQLzi9zDiUekow=;
	b=LQwkHVEE6QU3PDEyQBEFGNAap+kC5UQafsJyzs0HNjGK41yHXLwrG9qpwEld8iJK014q
	 VZUYqsBWgYfK3kbQThGnGyL2LMi0j4d0zaaHsG9q8uMlzw6XUx3lCcSRJ1DmSIZpFMQvq
	 BGGnaNyWhwNDORtQ7bHek/WT7TavRRWefiZiCvyWunzwfY4HmgjG3Wj+aq4iDNCOeRwBp
	 9cZ1Hgupij/mjxAze6YzkkHeJHe0H6RWFm4+I0h25Fa+/jPZeaBs7oDn6/zjoEXkyGcFC
	 NCZtwvD0qP4f7rOh1KiGjOlSCCsFAovJ8r1G3+/dqa0kTuX0uy+ECHIJol5T7OPaKFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=D8zSvPBQ;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBDD3606A680;
	Mon, 21 Dec 2026 12:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDD3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=D8zSvPBQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=NIAGN9tBOlc58b7Oe6MMC
	VqLgLMUZEQLzi9zDiUekow=; b=D8zSvPBQ+r340YVEknk5E+5UxoWTriObV1BAR
	iWS4Nm4sHOxOw0LAd9qLFxlfVmohxkPjqFFZnOYzsMGa7MW4c4xP2oYDB49XxpLH
	aAX3v2+ofZTxdd8QMQYIWD3Prwu9FVwKKNfqxyIE5TK+V9EB1eq/iOPMcln9EQ23
	GJK/0Q=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgA35h35ISlrJpu+AA--.35328S2;
	Mon, 21 Dec 2026 20:56:25 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAHtFnxISlrhXMxAQ--.46896S3;
	Mon, 21 Dec 2026 20:56:24 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Hannes Reinecke <hare@suse.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] scsi: fcoe: rtnl_mutex/fcoe_config_mutex AB-BA lock inversion
 and fcoe_exit() deadlock (withdrawing v1 patch)
Date: Mon, 21 Dec 2026 20:56:11 +0800
Message-ID: <179785777145.243232.8004225812935341885@whu.edu.cn>
In-Reply-To: <179782980660.186134.3606305206271049265@whu.edu.cn>
References: <179782980660.186134.3606305206271049265@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgA35h35ISlrJpu+AA--.35328S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJw45GF4DAryxAr15ur48JFb_yoW7Gr45pr
	13Ga17KF4UXw18JF4jgw48Wry8ur1kGFWxJryfCw1rGFZ5Ar1Yqr97Ga4rCFyxGrykJryU
	t3WrXr1Ig34UJr7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUICGsn9bQ3WQAAsk

Hi,

I would like to withdraw my earlier patch:
  [PATCH] scsi: fcoe: call fcoe_dev_cleanup() outside fcoe_config_mutex in fcoe_exit()
  Message-ID: <179782980660.186134.3606305206271049265@whu.edu.cn>

While moving fcoe_dev_cleanup() before mutex_lock(&fcoe_config_mutex) in
fcoe_exit() avoids the immediate self-deadlock on replayed
NETDEV_UNREGISTER events during module unload, further auditing against
Linux v7.4-rc4 (7cd8495c0f16) shows that it leaves the underlying
AB-BA lock-order inversion between rtnl_mutex and fcoe_config_mutex
intact across the rest of drivers/scsi/fcoe/fcoe.c.

Because resolving this lock inversion safely interacts with sysfs
teardown (fcoe_ctlr_device_delete()), netdev unregistration, and
fcoe_wq lifetime, I am withdrawing the v1 patch and keeping this as a
bug report for maintainer guidance.

1. Immediate self-deadlock in fcoe_exit()
-----------------------------------------
In drivers/scsi/fcoe/fcoe.c:2488-2529, fcoe_exit() acquires
fcoe_config_mutex and then calls fcoe_dev_cleanup() (fcoe.c:1741-1745),
which calls unregister_netdevice_notifier(&fcoe_notifier):

  fcoe_exit() (drivers/scsi/fcoe/fcoe.c:2495)
  -> mutex_lock(&fcoe_config_mutex)
  -> fcoe_dev_cleanup() (fcoe.c:2497 -> :1744)
    -> unregister_netdevice_notifier(&fcoe_notifier)
      -> rtnl_lock()
      -> [replays NETDEV_UNREGISTER for active netdevs on fcoe_hostlist]
      -> fcoe_device_notification() (fcoe.c:1816)
        -> mutex_lock(&fcoe_config_mutex) (fcoe.c:1862)  <-- self-deadlock

2. Subsystem-wide rtnl_mutex <-> fcoe_config_mutex AB-BA inversion
------------------------------------------------------------------
Commit 7eccdf005b2f ("scsi: fcoe: open-code fcoe_destroy_work() for
NETDEV_UNREGISTER") moved teardown into fcoe_device_notification(),
which runs under rtnl_mutex and acquires fcoe_config_mutex:

  Path A (rtnl_mutex -> fcoe_config_mutex):
    fcoe_device_notification(..., NETDEV_UNREGISTER, ...)
      [called with rtnl_mutex held]
      -> mutex_lock(&fcoe_config_mutex) (fcoe.c:1862)

  Path B (fcoe_config_mutex -> rtnl_mutex):
    - fcoe_disable()      (fcoe.c:1920 -> :1922)
    - fcoe_enable()       (fcoe.c:1951 -> :1952)
    - fcoe_destroy()      (fcoe.c:2040 -> :2041)
    - fcoe_destroy_work() (fcoe.c:2073 -> :2079)
    - _fcoe_create()      (fcoe.c:2174 -> :2175)
    - fcoe_init()         (fcoe.c:2455 -> :2465 -> fcoe_dev_setup() ->
                           register_netdevice_notifier() -> rtnl_lock())
    - fcoe_exit()         (fcoe.c:2495 -> :2500)
    - fcoe_vport_create() (fcoe.c:2645 -> :2646)
    - fcoe_vport_destroy()(fcoe.c:2683 -> :2684)

Even with fcoe_dev_cleanup() moved above mutex_lock(&fcoe_config_mutex)
in fcoe_exit(), any concurrent netdev unregistration racing with
fcoe_create(), fcoe_destroy(), fcoe_destroy_work(), fcoe_enable(),
fcoe_disable(), fcoe_vport_create(), or fcoe_vport_destroy() still hits
the rtnl_mutex <-> fcoe_config_mutex AB-BA deadlock.

3. Constraints preventing a trivial lock-order flip
---------------------------------------------------
1) Deferring NETDEV_UNREGISTER back onto fcoe_wq was previously reverted
   in commit 7eccdf005b2f because netdev deletion proceeded before
   fc_host/sysfs teardown finished.
2) Simply flipping every fcoe_config_mutex -> rtnl_mutex caller to
   rtnl_mutex -> fcoe_config_mutex introduces other hazards:
   - fcoe_device_notification() calls fcoe_ctlr_device_delete()
     (fcoe.c:1868, implemented in drivers/scsi/fcoe/fcoe_sysfs.c:848)
     while rtnl_mutex is held, waiting on active sysfs attribute
     callbacks such as store_ctlr_enabled() (fcoe_sysfs.c:301) ->
     fcoe_ctlr_enabled() (fcoe.c:1981) -> fcoe_enable()/fcoe_disable().
     Holding rtnl_lock() around fcoe_enable()/fcoe_disable() or across
     fcoe_ctlr_link_up()/_down() risks kernfs vs rtnl_mutex inversion.
   - fcoe_destroy_work() and _fcoe_create() call fcoe_ctlr_destroy(),
     fcoe_ctlr_link_up(), and fcoe_if_destroy() / scsi_remove_host(),
     whose lock assumptions around rtnl_lock() would need full review.

4. Possible fix directions
--------------------------
1) Clarify whether fcoe_config_mutex is still needed inside
   fcoe_device_notification(NETDEV_UNREGISTER) (since rtnl_lock()
   already serializes fcoe_hostlist and fcoe_if_destroy()), or move
   fcoe_ctlr_device_delete() / exchange-manager synchronization so
   rtnl_mutex -> fcoe_config_mutex or single-lock serialization holds
   uniformly without holding rtnl_lock() across sysfs deletion.
2) In fcoe_exit(), unregister fcoe_notifier before taking
   fcoe_config_mutex (or avoid holding fcoe_config_mutex across
   fcoe_dev_cleanup() and destroy_workqueue(fcoe_wq)).

Any guidance on the intended lock hierarchy between fcoe_config_mutex,
rtnl_mutex, and fcoe_sysfs teardown would be appreciated.

Thanks.

