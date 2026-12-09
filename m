Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860424;
	b=YLFQZvUsincaf6jQmlGZBS0GUzX7ZAS5ranuzCNrHBou4/T+oMImnQQbbqXsy9N7Ui3D
	 EresfTqWLHDLqcqU7oGjs7ZMu4A9CXU9RA2p7pXQ6Hsh5MRTQOHuQ/CFiMaF5ufoOOdsL
	 MI+1GtsNOOzyu6BzGFP/DqcFfEraw+6SpD2dKwNTCNk3wVVnY4nLOe82PPvglizgVnGxE
	 rNDsPEUhSzyRkbvSkFJnztOZ05QYgio3xQ+4cCSs3T8UjBl60gNTfxcnqIx7n2JCdLpic
	 KBJYiyjwHNEenTiYnlauWdmsADdsrxLyuMGdooK+3BuLActg/iZiarlCtDacIApCErQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860424;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=n+J5OjGvlGeNNZRVwSmmvYEyZJ3qSPLQWlVJ01bnks8=;
	b=ufLXkUlaj2uCM7AXtxVqU8o65rJbA7q/14nzVbhzb3N3j5wXEB6qfiVybu0XR5Vy9Fjw
	 lZtvm0Ijg1GkwwTjG6K49+c0bMqyVwAnnznc5lzpSigwYBfvnzMKIC3uAW75zWrro1Bma
	 tYIKiG8Co1MVaXDUGDNglaXdouU2DZ4EzGDAKZE1ArkA+N3qC0bP2pSGuSNnpQyjlWAQ6
	 3PpPffCPGKF7IcLNFXOm5Rv8KUeJm9sWNBf3gI+t7sVraJjM5lX/wxaPA684lDaxv+keO
	 w2mGNnz0io+yIKJRDlZQEr/cqFT572kh061SZ4zQ+l/PgU1p5ZOLNkuU9X/K71MR27w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jNFTMwIB;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B153606A31A;
	Wed,  9 Dec 2026 23:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B153606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jNFTMwIB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=n+J5OjGvlGeNNZRVwSmmvYEyZJ3qSPLQWlVJ01bnks8=; b=jNFTMwIB6HDg+yburCLcpuf8PR
	CgYqSdoe0gw4m2psT4T4eEIqfCdMUveO3NgJ7tWaecxOf8HV+Ym/JXCA2OMVcC/zAf68k4e+3RKSI
	0r1Ghb9m2B5B6At1q7HNk3SJlA2c8giEzma4g/PKiTzKxjaiqd9FQOLi13xgrsv++mvCiagMILpX9
	6zAN5kmbqD4929B32VJfBUA+/D+E3pilX12e7hH5KVDIgn9Ph1Seu7sp/B9luRF9REw/ggCoPKDiU
	GqCTqllULVKk5YPf00hvDKF+SrHELXxDQK7k0KqoNneJPD+ONMdiJHGtj56GzqzejMq2Df4I/rTSb
	tmP8irvg==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRTh-0000000DT0D-1USG;
	Wed, 09 Dec 2026 23:53:41 +0000
Message-ID: <ef34e7b7-84a8-42d2-aec4-f83e725bcb0f@infradead.org>
Date: Wed, 9 Dec 2026 15:53:40 -0800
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
Subject: Re: [PATCH 4/4] block: move block IO controls from fs.h to blkpg.h
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org, Jens Axboe <axboe@kernel.dk>,
 linux-block@vger.kernel.org, Doug Gilbert <dgilbert@interlog.com>,
 linux-scsi@vger.kernel.org,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, David Howells <dhowells@redhat.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-trace-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>
References: <20261209011104.2861034-1-rdunlap@infradead.org>
 <20261209011104.2861034-5-rdunlap@infradead.org>
 <pfsvqoktzjd47z2fc2wxycmax2db3yq4z4xiuafxckjngqt3dw@7hc7ueo6homz>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <pfsvqoktzjd47z2fc2wxycmax2db3yq4z4xiuafxckjngqt3dw@7hc7ueo6homz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/9/26 1:33 AM, Jan Kara wrote:
> On Tue 08-12-26 17:11:04, Randy Dunlap wrote:
>> David wrote in 2012 in fs.h
>> (607ca46e97a1 ("UAPI: (Scripted) Disintegrate include/linux")):
>>   probably all these _IO(0x12,*) ioctls should be moved to blkpg.h.
>>
>> Move the block IO controls from fs.h to a more appropriate place
>> in blkpg.h.
>>
>> After this move, I did multiple cross-ARCH builds and found 3 drivers
>> that need to include blkpg.h. They are patched separately (prior to
>> this patch).
>>
>> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
> 
> Makes sense to me although I'm somewhat wondering whether this won't break
> some userspace compilation (similarly as it broke some in kernel drivers)?

Yes, sashiko mentioned that also, and then provided a fix as well.
I'll send a v2...
Thanks.

-- 
~Randy

