Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264055;
	b=ovM1/W2HyWar4QefXg0pWnvIJiVJGT4DMvzT0Ih/yZMcw+38W9R+Bw/e9ERZdrBI6We2
	 35bGjH4T7ZR6t1DjRDDag6fjU4RKcaX8pMxPatpOekyzG4bXFnzHPUfZuAKaazKwX8VwT
	 1rz79l6vd/ObYgpynejyxeNT+PyQQgCLyL8WhZhmbV0CF7DjK3/4tSQ5d8iVGuJ359K/+
	 RGxixTjfjNXRlWjsxxF4KtmXBcseFr04pZx2cLaByojYNuBxPsDF5FS+J4yWt9h5LLtQX
	 a3stLqAbQkjVxhmuRq729mPTTMNjP7EWr+TYgZiPJSxlTBYXVPwKe8NddQx5XixjFwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264055;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=ssUlvjMebTSJgxV+7mnsIRu72RXAJAtR1Z5KznX4zHk=;
	b=aJgau6PO4lCDxCi4kytwVGaXQXCrswf7XRCMRkQtlMH7EULL4eRW3A0otwsXey6dVy4T
	 xs7Jdyy0svS3w73HcC9G+7o7u5fHly9LC0GyzfznVsAkmAQe2+vs7Gwa+CiUNOgdkMCar
	 Ro080QkPdeUainxio1K0lDjtnpg3J8tiUbmBHVjJmanVdNsllLubjUWqAjbGOToMRd8fH
	 k1wBEOrKV5xPWGf9Zdefsx+lR+uWmJHC1uGdfr8vfnHhQRGT6ZJ9JxkX+8hO8GnJcaUyZ
	 aAaybXxQ0e2KkbakHJ8nVlIhPoQxmaODHntL22JcyGG7OeNwmYqKHyPUTtZdb/GUDMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=arvHO5CJ;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC6F606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 05:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=arvHO5CJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:To:Subject:From:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=ssUlvjMebTSJgxV+7mnsIRu72RXAJAtR1Z5KznX4zHk=; b=arvHO5CJFUtP72YRYFUiXjz2fm
	3q5lJYXJy78Mc1YBiE1azep6trKHOBXGZT85SzfZBhvHwco79sni78XMLenHkKhKdBE8yeIQrBB1/
	DulNCp4+Gjrt5uzCjXY0x0ZXgnucjezpJPVtyYvlveUJ9SriRdEiCJX8bzDIOzADfZ/jR7RYzulZj
	m+ELXrIe5Rrnk9TP+hHZrCyOpiAU/f1joG1zdPiEILkXP0cvVovDSrSkQwTQCAHyqgFNajYERxB2f
	6OZmCg0R+DAxlb60bWANTJJBJr2uDT4GfLSxyqL8oS4Q3HV7uZxtlXrtOaB/FxXF0gF5d/jd49Q2g
	sYpcUD6Q==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKco-0000000H3be-2gKc;
	Sat, 26 Dec 2026 05:47:26 +0000
Message-ID: <b13cad8b-7b52-4ab6-ae27-1df48dafaf64@infradead.org>
Date: Fri, 25 Dec 2026 21:47:26 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Randy Dunlap <rdunlap@infradead.org>
Subject: BLKFLSBUF in scsi_debug.c
To: linux-scsi@vger.kernel.org, Doug Gilbert <dgilbert@interlog.com>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Doug,

What is the meaning of this code in scsi_debug.c
(from commit cbf67842c3d9
Author: Douglas Gilbert <dgilbert@interlog.com>
Date:   Sat Jul 26 11:55:35 2014 -0400
    scsi_debug: support scsi-mq, queues and locks
):

static int scsi_debug_ioctl(struct scsi_device *dev, unsigned int cmd,
			    void __user *arg)
{
	if (sdebug_verbose) {
		if (0x1261 == cmd)
			sdev_printk(KERN_INFO, dev, "BLKFLSBUF [0x1261]\n");


BLKFLSBUF isn't 0x1261, is it? Or am I misreading how the ioctl numbers
are composed?

include/uapi/linux/fs.h:#define BLKFLSBUF  _IO(0x12,97)	/* flush buffer cache */

thanks.
-- 
~Randy

