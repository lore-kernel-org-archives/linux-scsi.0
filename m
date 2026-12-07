Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660499;
	b=LxdnQbKFqBiVn+8wUkFVTNj1k9E0QetBYwda11mOVVyAazthl8qPCZek0Xr2tcdU+XhZ
	 UBUA4QxCsPC1Y/JE0F/Mdm50D97TZfbVvdxfb1r5Tq+LbQ0RAxAmOViOFP+e7tXI5y0X0
	 xWt1RZEvT9wFflbLfEHKmE1M/bhPg5BXJ6BPgnpg1PJOVej9sEjsEtk86pKvOEbZL/J3P
	 T9R2MMQvuitlNSeWQuJMDmqcT2bTxlRSS1EHdKlx9Yel3GAEls7+TGwZ8DCotqeETATg1
	 EOQKt0EBE8ITcS6weRqo3QtnxVViQWZpVcmAmElhw+uU04VBkJRMJy/UdYGYAEtUrUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CM4hWWsU1s/azztoLcKzoku/aeKShJwTfWc5eirYlTY=;
	b=5ETFYu/Tjp251M+NoDgeYeOzNMFR6f+r2uUZyd/rKNyl0qVsfhBjTixa0FNmpxYmYoZD
	 w+AcNtk0N/hhAWDW22klONgIz+Zs9YbguC6jF11gFpk1l3+DLUOWhN4ORIbE2h6uAFn6R
	 KBwCymvVYqbAui87XFSf34yqYdfdNRxFpi+zoPYxQMD5Ql5QY4j8WyeEfJdvxMmL8zP94
	 Zoy60cGS4U/2+OuhlCW67e4u3n+z4GxUufUt6rgYdZrtdiJTgzx2Pu77/62qMAW1POtpt
	 Z3GrGcVVzUlBFlpWTKjEOczzqlyaLAoArFBCHqMXdhWnx6eEnbtgTn6SRg5toqCekcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=TZbTACJw;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50CB606A31F;
	Mon,  7 Dec 2026 16:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C50CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=TZbTACJw
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jjnRQ26JYz1XM0nv;
	Mon,  7 Dec 2026 16:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796660496; x=1799252497; bh=CM4hWWsU1s/azztoLcKzoku/
	aeKShJwTfWc5eirYlTY=; b=TZbTACJwxJDdecCwc/UW6fAch4mXF41rUE4QQjwQ
	BDcZVlgyYSVIDN6oI8fyRTeupudjQCzu6YdqIdzMJU2YGDYL6IgOK8Fxy7kk2hn3
	uXzKNGEIyBRxyGcZyxQ8Ux/f6VDRxOpNgU8dsCBE2JQIk3eAbCgs8RjOkOApWaz9
	ItSyfGZz/qk/HCQ3QHY6yX3gDjdcQ12usxscatGxiFAOhg0wWzrpQGB4WnU1zV7h
	iwC0jpzPVNZxjD7QG/43pb+gWu1i4MzaDgHM2YL81eUes0DKyx3BE8qBV/SpRArx
	OkVsjWRBkPJTv18I8xE5FDQ2YZaSHNhkK8t5Ov1l3DKASw==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id LPYKkyuwERG9; Mon,  7 Dec 2026 16:21:36 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jjnRN254pz1XM0p5;
	Mon,  7 Dec 2026 16:21:36 +0000 (UTC)
Message-ID: <3dac7e5a-4ee3-4eee-838e-9daa9f3746e7@acm.org>
Date: Mon, 7 Dec 2026 08:21:33 -0800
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
Subject: Re: [PATCH 10/10] scsi: scsi_dh_rdac: Unlink dh_data from controller
 list on attach failure
To: Lee Jones <lee@kernel.org>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Damien Le Moal <dlemoal@kernel.org>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 Hannes Reinecke <hare@kernel.org>, linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207105742.2643076-1-lee@kernel.org>
 <20261207105742.2643076-11-lee@kernel.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261207105742.2643076-11-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 2:56 AM, Lee Jones wrote:
 >  clean_ctlr:
 >  	spin_lock(&list_lock);
 > +	list_del_rcu(&h->node);
 >  	kref_put(&h->ctlr->kref, release_controller);
 >  	spin_unlock(&list_lock);
 > +	synchronize_rcu();

This matches rdac_bus_detach() and looks good to me. However, the
clean_ctlr path is still broken if get_controller() fails, because
initialize_controller() discards that error:

	h->ctlr = get_controller(index, array_name, array_id, sdev);
	if (!h->ctlr)
		err = SCSI_DH_RES_TEMP_UNAVAIL;
	else {
		h->sdev = sdev;
		list_add_rcu(&h->node, &h->ctlr->dh_list);
	}
	spin_unlock(&list_lock);
	err = SCSI_DH_OK;

rdac_bus_attach() then continues with h->ctlr == NULL.
check_ownership() dereferences h->ctlr->dh_list, and if it or
set_mode_select() fails, clean_ctlr runs list_del_rcu() on a zeroed
list node that was never added and kref_put() on a NULL controller.
Please add a patch that moves "err = SCSI_DH_OK" into the else
branch. With that, clean_ctlr is only reached when h->ctlr is set and
h->node is on the list.

Thanks,

Bart.
