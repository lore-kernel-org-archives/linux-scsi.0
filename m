Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318628;
	b=UCYkeN1PVSKM9W0pzG8Uq0CY4Xx6rvwKn0LkdJThQyZ96TZxL924628LZTyjDtzaiUmy
	 z+KuEOvMlg5Y3x+Mup/3i6IUiH5WaG5BmRTBoY0SvkRxfFBZVAlwOx057R5BMcuBVvpLg
	 1BuC3jkHcIsksvzBpIHa8JnfUdI4Lh7mlvhqP4NBNuhgwnTED7q6n1JZf0h2f4DSriuNB
	 XpMmnKy+BLEvANKzXQhMgmei/krjXAjABzP9ZbCgHzx2zXUc61Kdtc6flMgUJ5kqoHOkA
	 p2DZltxwqhJ6boGdc31WY7BngysaMU8hlmZGUL00URTbPRDzM33IOim/e4fpu+M1Ybg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318628;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=c6NSOrMalI1RCB79ijdGWiq0Vb8qCHIOZDsbLaDumT0=;
	b=GnYv2ZFJGSqUcZ3zyM/8ygHKDQ/6lRRFmvSRudsQHlrRqenQalFtf7e2TGdX6Sn2k328
	 U6lvOQWRC6or3Y3sVSETJOHIlGu5eZv8PLewqBnDad1aiX/F/mKIm3QBUf6C7Slvdb/v1
	 8ZosGIqz+oZvbVIF1Kgpbg5GDY9547cO6stqy8Sd174ukpXHoyJqR+YJ7MzWJb68cxiXT
	 P40aOmS/n7gTULV2YJayPfJkqwkZGSr78x9OyWCHIC88ifq1rDodwLnCHR+T3+jCeXzyE
	 2+GPG+MYqHVPeZEOtGNtSTGWOS9W/Y4qlT+KvkKcKEHRfgGm4vHHAIl/m0FS5cMpFIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TK+05dZU;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31800606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 20:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31800606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TK+05dZU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:To:From:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Cc:Content-ID:Content-Description;
	bh=c6NSOrMalI1RCB79ijdGWiq0Vb8qCHIOZDsbLaDumT0=; b=TK+05dZUVgLDT14BlNvQ4t2tcQ
	WSrTySBd92G8k033y1Pe8bzPTMq0hHf8M05hnOWBTt6repDeAC68GVfnq4oDnW5jjn2WyDY+x6nDa
	vuxG0gExlbXt98/cmAxMwjaJJgH6BUoh4qDj3zBp6WUTc8ohRaQCQBZrA4UiD/8CYIedVbG5j/ZS6
	vCUAR9FmAcNcIaJnsNztM84RCmRvuHUzWxQL8iFImBS6ghzSFanAcV8MCnf8RONshm9qOhplw4gp8
	E8jUKypi0VkmF6Or2ocyXMHZfodaAu9KnHibKepk6XqN8wDWs7dqfn6xBskcP1c/LKQk52LPZzxCx
	huSy3NEg==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYp8-00000000DOH-0POZ;
	Sat, 26 Dec 2026 20:57:06 +0000
Message-ID: <4512be9e-534b-4208-bb05-cf43702b1fb1@infradead.org>
Date: Sat, 26 Dec 2026 12:57:05 -0800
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
Subject: Re: BLKFLSBUF in scsi_debug.c
From: Randy Dunlap <rdunlap@infradead.org>
To: linux-scsi@vger.kernel.org, Doug Gilbert <dgilbert@interlog.com>
References: <b13cad8b-7b52-4ab6-ae27-1df48dafaf64@infradead.org>
Content-Language: en-US
In-Reply-To: <b13cad8b-7b52-4ab6-ae27-1df48dafaf64@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/25/26 9:47 PM, Randy Dunlap wrote:
> Hi Doug,
> 
> What is the meaning of this code in scsi_debug.c
> (from commit cbf67842c3d9
> Author: Douglas Gilbert <dgilbert@interlog.com>
> Date:   Sat Jul 26 11:55:35 2014 -0400
>     scsi_debug: support scsi-mq, queues and locks
> ):
> 
> static int scsi_debug_ioctl(struct scsi_device *dev, unsigned int cmd,
> 			    void __user *arg)
> {
> 	if (sdebug_verbose) {
> 		if (0x1261 == cmd)
> 			sdev_printk(KERN_INFO, dev, "BLKFLSBUF [0x1261]\n");
> 
> 
> BLKFLSBUF isn't 0x1261, is it? Or am I misreading how the ioctl numbers
> are composed?
> 
> include/uapi/linux/fs.h:#define BLKFLSBUF  _IO(0x12,97)	/* flush buffer cache */

argh. Sorry for the noise.  hex vs. decimal mixup!  :(

-- 
~Randy

