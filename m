Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436442;
	b=EDwXCTLvoZ1EVPd0mbNxu1Hce32Ym7NBfJq11mMiZ851BOLTw2No3FIhcaGWZl7HrjvZ
	 EaTL/OjoH88YPxmNaLAVBFgDwHbOuZhtvZ4+DW0nnfZpd0XRfdRmA6MxW+rEj+TkSntIS
	 rvwglXoxnw8iXZnSKHusVzwO//gCkjWJXd45C2ftPgDy9KciI0zawOLy9zB3rdwoWgOeb
	 3MUtimalPiwWzFCaUyUMZ1PSYDAGocD5dfu6K1zUDwKHyTpIEh9+/dzhlCtKKDDrXLkf6
	 dYCO+462i25a5pkofHxK+/KlphfMj/ZLAsrzpn4J/g5YUGW9kjBuqAsgQf2pbucIAlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436442;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=DdYKbjbBG7qMRm0xfzUAHRsz3yXKGiBMTOednpH0NRM=;
	b=NsDFDOkYgSfkZuykkfv/2tzWLHFOKF+bwx7Iuus49jmeAiOdgHmXW/Zc0ukmyqRH1hFD
	 +qbL5dfD5fSnFtMhJG8XIKtHNPtbu0hrtIQfzTSe9meDTSmQevTpz/tSZCGzFi08Sk0g1
	 vfQtWyqlPSvmb6f6/qGqzla1d+PnBkyrVr76TI/nmQXwcXsc/qdznaaB6WWduHuC+d9rJ
	 5SqXjBu1rEOFH8nQxpRHHyfhO7pv6Bn9nI3wMPxIBrEkQqekTZ4d6mVEMa3EBrK+KMMui
	 w/q/4WeALx7VGZ+lYQklFTg9EK3oK/Pw6egYI1CzRlQ5A77YRvp05WfgSjtRtlwWJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=S1eMZhZV;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D60E5606A682;
	Mon, 28 Dec 2026 05:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60E5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=S1eMZhZV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=DdYKbjbBG7qMRm0xfzUAH
	Rsz3yXKGiBMTOednpH0NRM=; b=S1eMZhZV3+IFmVV2gvFRn47D+qqCmtjPM4NfY
	PxccHoqHibBSxcNQStOrKv6IHMlmXMMzLEANe+PN1M6ibNb5R5rUgrd3twYNJCly
	GHdQnHkDbQJyGKiyH2PRsCoG7VEDdDbeqtrf3S+gNokbhxIJePwk499SfHBiz5KE
	B3btjk=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgBH9RxX9jFr_PbGAA--.28445S2;
	Mon, 28 Dec 2026 13:40:39 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.61.8])
	by mtasvr (Coremail) with SMTP id _____wAXDl1N9jFrGcUnAQ--.44637S3;
	Mon, 28 Dec 2026 13:40:38 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dongdong Hao <doubled@leap-io-kernel.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Martin K. Petersen <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] scsi: leapraid: deadlock between adapter_reset_mutex and
 leapraid_clean_active_fw_evt()
Date: Mon, 28 Dec 2026 13:40:24 +0800
Message-ID: <179843642454.7781.14163544034958233596@whu.edu.cn>
In-Reply-To: <ebb64b2b-cd69-4b07-8a03-a706ea356fb1@leap-io-kernel.com>
References: <179791928684.243262.12331260322423663305@whu.edu.cn>
 <ebb64b2b-cd69-4b07-8a03-a706ea356fb1@leap-io-kernel.com>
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
X-CM-TRANSID:Bg4BCgBH9RxX9jFr_PbGAA--.28445S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWrtryxZw1UXFWxAry5Kr18uFg_yoW8JrW8pr
	Z5Xr13J3yUGFn0vrZ0va1I9r18Z3Z5GFW8Awn5Gr4UKFs8CrnrKrWSya12vF10grWxXryj
	krWjg3yrCFsFkFDanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB2b7Iv0xC_tr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU8eHqDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUPCGsxMDUWzwAAsG

Hi Dongdong,

Using mutex_trylock() in leapraid_hard_reset_handler() when called from
the firmware event worker (keeping mutex_lock() for all other callers)
looks clean and minimal.  Since an ongoing hard reset already holds
adapter_reset_mutex and will run leapraid_clean_active_cmds() and
rebuild topology, yielding from the firmware event worker directly
breaks the cycle without weakening serialization for other reset
callers.

Two small details that might be worth double-checking when implementing
it:
1. Checking adapter->fw_evt_s.cur_evt_task == current (matching
   leapraid_clean_active_fw_evt()) cleanly detects firmware-event-worker
   context, since cur_evt_task is set at the start of leapraid_fw_work()
   before any event handler can invoke leapraid_hard_reset_handler().
2. Both leapraid_req_cfg_func() and leapraid_send_enc_cmd() unwind
   immediately after leapraid_hard_reset_handler() returns (and
   leapraid_send_enc_cmd() holds enc_cmd.mutex across the call), so
   returning early on trylock failure also lets enc_cmd.mutex drop
   promptly and unblocks cancel_work_sync() in
   leapraid_clean_active_fw_evt().

Thanks for looking into this!

Best regards,
Keqin Zhang

