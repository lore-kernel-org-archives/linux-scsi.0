Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272125;
	b=nn1swG9+U3kJYKb015C4wqv201DPrqCCJreZpcqnwIi69iRepcy2em70MAOQ76zp6hhm
	 HB0kt9Z6x4rXhJ0LS23DJ5NaI0NBz5T9+odWuTajVuu2AgTjNZdHltaz4ADmOblv2ENZC
	 KhdMoJ/t5JMr1cHBqF3aDdp3cefC5p/LhWA0lTUk/GFE7GqayaRVVcZeTVMSZFkhYIrWO
	 FAa/MJeor+e0AaUMbLjf8wmDOEB6VSj6J1xfB9fo1sA9LrgrH3vqAA1K57GkTOiWXTZem
	 4CStFyComA7pdZug0sKazfiVu2mFY7BikdII1bESYr6bEFeKIFCuCcAE7lOfyk9kD8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MwtWg0CJwia/0mjnSHbM5HyxUJY0yC1hv2bNNNPZg/0=;
	b=hQryYMbQ59Nc9crexoxDv2ljM+Tvkk9YIAUNdCOknzf7SKdrKaODVEjI7lVVaQ7UVVtS
	 LIXtqkSpj/QFJ9EA34OeFtERlYU/jrteoaW4qCynLxLxcdWlJZCSHHC5MZkYiJarqVq3x
	 Owd0kQEBq9nHPOQt204axZjHXIUn5MUYLEVgU1XU8bjFW+52ORMt53FIBEr5n8vaUoy13
	 CBgmvUKUnZ/0XIaKS882O/8p3OMe6vUE3mN79TLuY3lCNebyJiuufKAkN+yeEoZAjMOIa
	 EQKT1fOj1RJI7jbPVWL6rZRWu/3L3QdduXhnOITg76zXgz3w6VqWenBN5ACL/pwZi/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R2Gzkw0x;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD73606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 18:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R2Gzkw0x
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so8609340eec.1
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 10:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272124; x=1797876924; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MwtWg0CJwia/0mjnSHbM5HyxUJY0yC1hv2bNNNPZg/0=;
        b=R2Gzkw0xsm8r/CkBZAqtSSTr9v/hh5IUVJLl4e0o0t42h6eL6N5S0tXfXlcGCWnOPn
         FspHRD5AxyCfxTvNlvq26JtdPn4ayWutbIQiZxWiHsYX+XqbBcw9DEMEnDahrsRxqUoN
         NLBYi1YGHtAmmwqyDX1u+C6YAKlQJbhfHL6kntzltdczv3AeUTcqqT7JNyCTocbXxmzV
         KgWSX+2RfNOzIUKCFDwMIeFKjVZT0t94+Q6MwwiFMuUxJADwLLDJquAzNdprSlrfyamZ
         dv5aT2PjGSyHhtbtwRnRm+yq9OuycbN3LirPb80H5QRDRZgGFpzc0R02INE0S8xzO0Rv
         pBMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272124; x=1797876924;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MwtWg0CJwia/0mjnSHbM5HyxUJY0yC1hv2bNNNPZg/0=;
        b=TArdMYTc7MwAMLYbb7dxfzmWRFBTNMIES0ipbOMVdxAva89ZJ7Df+4XM0ftC39U2tF
         t/wRORrmGCxBnF4R5AoryxLjmrwNL1TPzG1XrwtZs1hSWoSvOYMHbJ6xY+OciT2YBgUz
         mMy5DbB/vQ7SXDPhtnWADJdfoAAzbocJ58dMvhDV9hlX9xKu4Dkzu+8EFpDjM1zwMaD/
         avY8jSAnWlYvMTEcy9dNxL/DKjIlA3IJ6ACeaiaXksiKL4UB7vw3tfAFJh0dYi+d8E0G
         HYdFHvPc2AtWMVAUlZOT2dkYuqk7Jdf3KqQbWzDsc0oXn5yWsd4WcZc7BVLo1iSZAVau
         YtKg==
X-Forwarded-Encrypted: i=1; AL+hErFhGXzPwB2DFOx9Se8mHqvPfYp3uDPvyFLHmqfTE3ME80Th+y70UqpqpoF2O3hi6zOadWIi6+XHJAJO@vger.kernel.org
X-Gm-Message-State: AB4q+uHrluUfLFB1uynIbTu0tL6u1L66BkfZSdUKq8OLQL8BuiE0GC5P
	rNjn9TH8UZ5OLOod6SN6BYHrquAqvQKI7n4YnQ5J3xGjBsomAY7lx2MiPMWm/7zcrYwUUo4dB6i
	d7M90uo/4AA==
X-Received: from dlgu12-n1.prod.google.com ([2002:a05:701a:cc0c:10b0:1b5:fdd0:604d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6da8:b0:386:a93c:a637
 with SMTP id 5a478bee46e88-389fc98d269mr8858313eec.34.1797272123995; Mon, 14
 Dec 2026 10:15:23 -0800 (PST)
Date: Mon, 14 Dec 2026 10:14:24 -0800
In-Reply-To: <1794995806-5835-7-git-send-email-shivasharan.srikanteshwara@broadcom.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1794995806-5835-1-git-send-email-shivasharan.srikanteshwara@broadcom.com>
 <1794995806-5835-7-git-send-email-shivasharan.srikanteshwara@broadcom.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181424.535496-1-irogers@google.com>
Subject: Re: [PATCH v2 06/37] scsi: mpt3sas: Fix invalid kfree() of
 fw_event_work event_data
From: Ian Rogers <irogers@google.com>
To: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>, 
	"Martin K . Petersen" <martin.petersen@oracle.com>, linux-scsi@vger.kernel.org
Cc: sathya.prakash@broadcom.com, ranjan.kumar@broadcom.com, 
	chandrakanth.patil@broadcom.com, sweeti.vandure@broadcom.com, 
	thenzl@redhat.com, mgandhi@redhat.com, loberman@redhat.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 18, 2026 at 1:56 AM Shivasharan S
<shivasharan.srikanteshwara@broadcom.com> wrote:
>
> Drop an errant kfree() of fw_event->event_data, a flexible array
> member of fw_event_work rather than its own allocation.
>
> diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> index f78fc0faad61..4bc2f7ce4aa2 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> +++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> @@ -12270,7 +12270,6 @@ mpt3sas_scsih_event_callback(struct MPT3SAS_ADAPTER *ioc, u8 msix_index,
>                 if (!fw_event->retries) {
>
>                         ioc_err(ioc, "failure at %s:%d/%s()!\n",  __FILE__, __LINE__, __func__);
> -                       kfree(fw_event->event_data);
>                         fw_event_work_put(fw_event);
>                         return 1;
>                 }

Just confirming we independently ran into this exact bug during a GCC 15
x86_64 allyesconfig build with -Wfree-nonheap-object (with kfree()
annotated via __attribute__((malloc(kfree, 1)))):

  drivers/scsi/mpt3sas/mpt3sas_scsih.c:12275: warning: 'kfree' called on pointer 'fw_event' with nonzero offset 316 [-Wfree-nonheap-object]

event_data[] is an embedded flexible array member inside the single
kzalloc(sizeof(*fw_event) + len, GFP_ATOMIC) allocation from
alloc_fw_event_work(), so freeing it on fw_event->retries OOM passes an
interior pointer to SLUB immediately before fw_event_work_put(fw_event)
(compare MPI2_EVENT_PCIE_TOPOLOGY_CHANGE_LIST right below, which only
calls fw_event_work_put(fw_event)).

Echoing Sashiko's note, adding:
  Fixes: ad5957193107 ("scsi: mpt3sas: Add firmware event requeue support for busy devices")
would be helpful for stable backporting.

Thanks,
Ian
