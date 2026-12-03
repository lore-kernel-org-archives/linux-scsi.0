Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265731;
	b=tkvzUI8a0SU/IoJHBsLy8nx2/5ZCaPQFJ99ltEnWYMh3Y1W7qgAyMhSvKb1TtRJQdSNV
	 sCIrah3I2KLNkspIgxndzy/Zdl69HWPtgzQ0q77Bm0mC1MTIcV4/n0NexBKP0Y0lPyD+y
	 eBs96/1VtZqvz0mkPv8k7KdX+ekMoLjyR/OjaXjnKXeis10pfTGfcqgkbI5xZ07XJWQq5
	 G3E/CnrO8ZYeUpl7eTkixQinFPRjf6GPYstFoszGzIie85dBeF6+j7zVF4mAAWWIRS8IZ
	 Tg+3rhseG0KKIU0Z3Wv0iE271KNrsPq8CT83mLGb3kF6cYwU7qYI93QcBLUyVr9KiPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265731;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=FoIPdlnGSgiR5IsiCUldmeS1NXVC4fonKtI32goMEUA=;
	b=QhP5Ixng+hHwiYOzidlYjM9225j4kKQOGNRfVTd+/ZAv/U60du4pB3TiR/UdGMI3SB4V
	 hJlla2swUbmpjKJfcBFPn3w3johs+6flNygN3mIvHC9tnIoxdAnsgmP5HhoCWphlxU0qp
	 yU/B0A0jS34cYaHhyxjlUa5XRDs90P5JpNC9WqCUfiGLUAS2i7JBvHMN5sApXoQujMc4n
	 NNhkheuSIKQXQ6Vxx97rvkgTRtzY3TcbgQp/T91ETF6sxOWkaZaNNMrT1VkqBbliVqhqA
	 6eCTjdz394go9i5WjOW+OHteU39UGfjhRtYsqlqfB/6SQ8A7pROeKVOpZLLxawH+wNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48A1D606A322;
	Thu,  3 Dec 2026 02:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A1D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=FoIPdlnGSgiR5IsiCUldmeS1NXVC4fonKt
	I32goMEUA=; b=Y+jT14MPGFQ09wE41WFOVCohqpeaPDDxQCxDFhdXvl40Kx+iHp
	gD580OqFgv6qb5Z0kHkm4WGGsJGTZOA+hoWgmSIad4EDlcP2rVRP2nWbyb9lFiZW
	19pCoRnR7DStqoL5M7KB0w06P1iUswpYifKvO1az/JGL+BTRhKBlFqV/g=
Received: from q.localdomain (unknown [113.200.174.40])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkD2OgDp1hBrda5+Ag--.8125S2;
	Thu, 03 Dec 2026 10:41:54 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Bart Van Assche <bvanassche@acm.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] scsi: core: Protect host_busy reads against tag set teardown
Date: Thu,  3 Dec 2026 10:41:44 +0800
Message-Id: <20261203024144.22289-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b47251c7-dcc1-41c4-81b0-db03f5e2fcc1@acm.org>
References: <20261202120443.15341-1-23159100078@stu.xidian.edu.cn> <b47251c7-dcc1-41c4-81b0-db03f5e2fcc1@acm.org>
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
X-CM-TRANSID:BLQMCkD2OgDp1hBrda5+Ag--.8125S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtFWDJw47Cr1xWFW8Ar1fWFg_yoWfuFb_ur
	Z5ArykGry5WFykCayjkF18JrsxGF42qw10vw48tw43tryFvanxWws5Ar13Xr97Cw4kCr15
	Aws0yrW5ur17ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb68YjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4UMx
	AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8co7tUUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUQCWsQNsxXfwABs2

Hi Bart,

> ... adding a kref_get() call before scsi_remove_host() and a kref_put()
> call after shost_busy has been removed?

I scoped the tag-set reference to show_host_busy() so that each read
pins the tag set only while it walks the busy requests.

If you mean taking an extra tag-set reference before
scsi_remove_host() and dropping it after host_busy is removed,
scsi_remove_host() would wait indefinitely with the current ordering.
It waits for tagset_freed before unregistering shost_dev, so it
cannot reach the point where host_busy is removed while that reference
is held.

Did you have in mind removing host_busy and waiting for any active
callbacks to finish before dropping the host's tag-set reference?
I can rework the patch that way if that's what you had in mind.

The original patch is available here:
https://lore.kernel.org/r/20261202120443.15341-1-23159100078@stu.xidian.edu.cn

Thanks,
Shuo

