Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717151;
	b=CBFU+EBy2VXN03dxhi8mulhnnMdsvqC8kTHS3xSYACABbrswcSdqO8h8JaxWPU7yLmrR
	 sNO8GhxYq+Cp3QTeEMYdj4EZ/HofwSLLoHCzAVJfKnbk9MC/a575XblDc5QdqwA8rq1/P
	 xFtYOD63Pl14840qKPmc4fT6+IBpI7GG/URJpV6peG74BAmTDEIE381mKATF7N0rvD+iw
	 gwVsM2as9Vl5+Hu+E8mtbP7IiKPxfmjj8ec5jpT1+dJxiLixRtJXjMIOLhr7m5rka++h2
	 z3BUbT8LAEnPgGlHuF1VP0huV8yCe7ENp7eqJlxj6FMjV8T0X2e6Y2+AQ5wbbLmNtEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717151;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8u+z0DXyoMSsVMh7Mfeh/F0dIKQrjKIO1gXdtIoXUQQ=;
	b=V5bh5syCjR5jBROiBRLN8uH96qvHwb+nzl+3tWfp/m5i8JkrI/nNmmITIKjq+FsEdUzE
	 Ky7sAmOvy3uNjvgBUCUkEBxx8fnHL5GwyImCEFf/iiOnPouoHwydRbh9mvhL+OQOXLiny
	 sBY7lHPcMEiXzWawHWh6keEhF9s7obgVhiwkGZ6ckcamoiJIztx7zVFJKMooLOjdmDZEM
	 1MmJzxc2eY7AlHCLwp3qjhPQGh8TgiJeqDF8GTjXPpqRhCKDqo1n6jd45E3OB0fonOwmi
	 v3UVTaKArsj3vS1yTV62OBxIRCdq7zBadPxuIawFAaxkvdvM8VbRxx9flMK6lhL/EAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWhuCx3l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945A4606A31D;
	Tue,  8 Dec 2026 08:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWhuCx3l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E1D21F0092B;
	Tue,  8 Dec 2026 08:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796717151;
	bh=8u+z0DXyoMSsVMh7Mfeh/F0dIKQrjKIO1gXdtIoXUQQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WWhuCx3lpci1eJLE+IGtC/2ciOXYieVJ0i51dxCMBNfbjEGslTxVn+89A+G5y0m0t
	 TOO69qQ7GrKPyvuhqD6vcKw/pBpIIx9wtzX/d9FrTRxR+fsuajnkZgWj6GNyIsk3GX
	 TqYJ0v8ma9ZIFb3uvztYEhAUOrqqFxhlAINpRDqCK4NFm1xWJFsNYOAFNQ9EoPOdmS
	 ZKn64SzlrVjumU78/DgJy4tPIO9MQkB6nkUL0hsHAu2hxI/IT0NHHfWpTx2iwpayaZ
	 UAwNRb1X1KXCLekN6gmoUYC2WU51C7dXZVwVMgov33DIeIBaQADR2Y+wSJjNVU94xd
	 VBNowojZcXKjQ==
Date: Tue, 8 Dec 2026 08:05:46 +0000
From: Lee Jones <lee@kernel.org>
To: Bart Van Assche <bvanassche@acm.org>
Cc: "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Hannes Reinecke <hare@kernel.org>, linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 10/10] scsi: scsi_dh_rdac: Unlink dh_data from controller
 list on attach failure
Message-ID: <20261208080546.GK12361@kernel.org>
References: <20261207105742.2643076-1-lee@kernel.org>
 <20261207105742.2643076-11-lee@kernel.org>
 <3dac7e5a-4ee3-4eee-838e-9daa9f3746e7@acm.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3dac7e5a-4ee3-4eee-838e-9daa9f3746e7@acm.org>

On Mon, 07 Dec 2026, Bart Van Assche wrote:

> On 12/7/26 2:56 AM, Lee Jones wrote:
> >  clean_ctlr:
> >  	spin_lock(&list_lock);
> > +	list_del_rcu(&h->node);
> >  	kref_put(&h->ctlr->kref, release_controller);
> >  	spin_unlock(&list_lock);
> > +	synchronize_rcu();
> 
> This matches rdac_bus_detach() and looks good to me. However, the
> clean_ctlr path is still broken if get_controller() fails, because
> initialize_controller() discards that error:
> 
> 	h->ctlr = get_controller(index, array_name, array_id, sdev);
> 	if (!h->ctlr)
> 		err = SCSI_DH_RES_TEMP_UNAVAIL;
> 	else {
> 		h->sdev = sdev;
> 		list_add_rcu(&h->node, &h->ctlr->dh_list);
> 	}
> 	spin_unlock(&list_lock);
> 	err = SCSI_DH_OK;
> 
> rdac_bus_attach() then continues with h->ctlr == NULL.
> check_ownership() dereferences h->ctlr->dh_list, and if it or
> set_mode_select() fails, clean_ctlr runs list_del_rcu() on a zeroed
> list node that was never added and kref_put() on a NULL controller.
> Please add a patch that moves "err = SCSI_DH_OK" into the else
> branch. With that, clean_ctlr is only reached when h->ctlr is set and
> h->node is on the list.

Very detailed, thank you.

I can work with this.  Leave it with me.

-- 
Lee Jones
