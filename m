Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140642;
	b=RzptAKINZW+GEnuG6Okfy5gfP0u2sh9McYBF0xJ0g4AKMJsF3QCCPtzxhrsRB9XoOyIJ
	 Pz2BA829sglqjbPEZznQkURtMoRK9uaejbOAcOFxPpXFTt6UkFDi122npHbJJiVMtu1Pj
	 cHu6Op9hFXDtFuUbgnSkxAHecV2wHPQbeFYv9tFBRfIBAvA60w3e4Rb9yq0By7+j4Ns/E
	 lB3g9F7JNnvj+mYrY2IfEZ4AmtBnDgy9j9L5itvGAPVGAcRgHTX7rtFQtXrruu8FL9/AR
	 m5maPOI4YX0+4eTj+wGhvLpnBTJBaVLYyA992e0oQKfmOZdDBOLBPhJ7fn7OpthnfPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OZ8XNeug5aja6CKCBbQUT8VJWCRc3AJiWFAAhW5Qnxc=;
	b=hrI3jbngbtZtuOvJlslifTnNKV0mpf3QY15ALHFXLMDiP7FxXDNidjSY7IdZmiTsahte
	 q4nY36kcg8viFntCO4IBhi+CJSGNN6HBksV5UvI53YN0Z1WCqNVQ8xWBkKfISQ+0hGNlJ
	 1NkJca8PHkPHqra7T1l4IdATf1T6QGdqO4IDgS0/ln6CiObPqOtl4gnk/UPXK0BU0JBVk
	 KeK2IOaXYJvBWdnlLWpO455dMpwKYqaeWQtJuH/Of2PsJoD+Dqt7u19JhjAAx61flynyE
	 UwmH+KN0ClXIjVCXXaqg34Z7kZnS3inwKBSddekhE3dAZpj6FxDNXGUwHHu7zWPqsAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kytFELwC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ixRRXx/8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D729606A331
	for <linux-scsi@vger.kernel.org>; Tue,  1 Dec 2026 15:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D729606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kytFELwC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ixRRXx/8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F78QN2749451
	for <linux-scsi@vger.kernel.org>; Tue, 1 Dec 2026 15:57:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OZ8XNeug5aja6CKCBbQUT8VJWCRc3AJiWFAAhW5Qnxc=; b=kytFELwCTj12D+IP
	rhmZNa2bsi9aCziQO3Nqn38yZch6uPcXphw9z5limQ9qmaQPVtWl58ByI1Lmo1KQ
	OP9R0U8aciedvCPnqsw79TaLqgZsO7jYj+OPl37C59FBX1buxBit7Wd6eenEQ6ZJ
	3N47eQfg+vQvoP1LVwgOSKNXaauQYnWWdOLvPJLAtoyfBZmFZWmD/5DBU2XZrp8M
	9NwIkuap3FnSrRi3R2HT2fSOr9VoiBawXsl/ZhgcRqA+A2nhZCOssTlN/rNZfGvH
	m4fLrjmSVpCHu0Z0V4HRzxFgeDrbqfYkZHUpbuF/MseBIECnCuO6QQj0nQqNYrXQ
	Hi2JsA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33jcn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Tue, 01 Dec 2026 15:57:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13891814eec.1
        for <linux-scsi@vger.kernel.org>; Tue, 01 Dec 2026 07:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140639; x=1796745439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZ8XNeug5aja6CKCBbQUT8VJWCRc3AJiWFAAhW5Qnxc=;
        b=ixRRXx/830B03xLtjMKeJzWuRqn1ugorhsRV5C2dypELUqBzSJ0WU+CJeSFGpz7Up6
         F4+D+MH++LwSkd7+pRI8ojYk73vH5BRknIlzNiHavMMJqqvZsrNXPFbe+aH/nkxLJaLK
         oLrpY5J0pWzul7idZdVNOcazHOwb5yDg2loVdsnNXoNVC1//+aVVEibCCJUZfGwxjqeU
         TMtOAAprveDEa0NglcgAACtT03fdxB9B+ZxwLp2xr1XuzNzzIeQM0Tk/q5UOmVY51CHJ
         lG5kfDQtGub+AFzL98RqaToRnB47u/H0uhDRzxSu2cbx0iCklD76l9NDEPWvIY7EvIdH
         zL/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140639; x=1796745439;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZ8XNeug5aja6CKCBbQUT8VJWCRc3AJiWFAAhW5Qnxc=;
        b=c8KbLOYTePuNsjmsoqwjKuuBInvC6DzI0a4KY20tq3/kggM13R02AZardWf9U1XvMV
         00kkyowu3W8LrQxa8NgISxDpCncGh01Rn/g2VCnPgyBUEqga62WTBdQ9sXFXvP9bCcUH
         rFBkO2h9z9MR8yp5I5RytM04eDDg/YibzQtj3MDLqpJq7hwSPMmsL3thxOnG+aH6jKx4
         U8K2WfHpBTjVHynCzYwTy9jw9/XiF99jm/O24q0y0XWYqFTdplNAbcxaYW+bGf7zH308
         RLWVdPePkZZopL9qvG8MkYB0HyIcOVxyZA056NArcshmuZAxZKLWNSCMaMaEWHUvd/kP
         LbuQ==
X-Forwarded-Encrypted: i=1; AL+hErF2/i3cc5CZG2Pt9vjldYMqGcckM9jE+3CdQA/vh6LCUuSRDs8i00IC7aOv+dphBE106FiwSQ2ZV4wr@vger.kernel.org
X-Gm-Message-State: APuU4Z/1uKxxYTgxGr3M9lfTOo0kK0LzDmc7JQ6uqnFYNAv1TrcqxkJn
	rMMnbci1Qy4CLJX5fFsJoRcQnWKD1CAHjJDFk8GTG5FEC+8KeBxrmOZhTY18aJZQgIZG+AUb+x0
	QMtqBOEyd8B1yk14OffudZt+H7ruBfQ4bs1y0Tjon9LKZrpF5yfwuXBqxO8DkIRPD
X-Gm-Gg: AZFdTZdwpdmPtQ/8k6JMQ6Jgmc5NDK1ZXk2YvekG4mh5Mdo/DsD+Z2UZKE+fza7Cc0j
	l4sOqWhN4RLWLoygOjAwUq3y4gCjCE/ueholqEDWP2fF4ogBkvoYKSdDV12mVZ5CStqLXFpxdLI
	6eJExB2l7PIrE0HGwISGHeHIUdUgrnlUtpnIC8VOjmcnsJagIokcKdQ8p8in8PiS5e7tW4htb5g
	r5f1Y6eqdeKlOJvNnlm/IIWirr4T4nMLWThq06u5SBzlHcau/MMy235l8Oaga+BUQIXliidUYFA
	qslVJQXf75VBvSLiUYEok0pQpEX8wvUQZLYUa6e+P+3qZW0iPLnDzMyitweVG8qH3JmlC0H4hnW
	FRREVy845tE0YSslbsZ5k3dP9i73EBLnls0tqZsSu0mGjbeGORExrXnwPp0XWZZUvQTEhV9081t
	jNXg==
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id 5a478bee46e88-386b52636aemr28144146eec.41.1796140639236;
        Tue, 01 Dec 2026 07:57:19 -0800 (PST)
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id 5a478bee46e88-386b52636aemr28144100eec.41.1796140638491;
        Tue, 01 Dec 2026 07:57:18 -0800 (PST)
Received: from [192.168.1.8] ([122.177.246.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm45128901eec.4.2026.12.01.07.57.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:57:18 -0800 (PST)
Message-ID: <7cf2d678-6785-49f4-85df-a3fcf4741405@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 21:27:10 +0530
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
Subject: Re: [PATCH v2 2/2] scsi: ufs: core: Do not recover the link
 concurrently with a PM callback
To: Peter Wang <peter.wang@mediatek.com>, Stanley Jhu
 <stanleyjhu@google.com>,
        linux-scsi@vger.kernel.org, "Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Bart Van Assche <bvanassche@acm.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
        Brian Kao <powenkao@google.com>, Can Guo <can.guo@oss.qualcomm.com>,
        "Bao D. Nguyen"
 <quic_nguyenb@quicinc.com>,
        Hongjie Fang <hongjiefang@asrmicro.com>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Hoyoung Seo <hy50.seo@samsung.com>, John Garry <john.garry@linux.dev>,
        Hyeoncheol Jeong <hyenc.jeong@samsung.com>,
        Jens Axboe <axboe@kernel.dk>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261113111202.3551341-1-stanleyjhu@google.com>
 <20261113111202.3551341-3-stanleyjhu@google.com>
 <77e60c6e52705b3abd97d72ab3a766a5e6ba229e.camel@mediatek.com>
Content-Language: en-US
From: Manish Pandey <manish.pandey@oss.qualcomm.com>
In-Reply-To: <77e60c6e52705b3abd97d72ab3a766a5e6ba229e.camel@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: -2F1JKORLzWCeu0DZmi1QnkekKxfG5NL
X-Proofpoint-GUID: -2F1JKORLzWCeu0DZmi1QnkekKxfG5NL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX6mnNhdkqaRQ7
 UxkZt0od5RULBJ/biZzmDV5RKD8Gt4S1gMeJDoONAZwIh4OcwxEyReNyHWXRF3p3M0TYEAkHEvi
 Rl0ZFVIdjnnn8W/qCTwBBR/T5/gNOTO01JMv+QvYSTTwtKECZXW0+GGwJd6scN3OkZhJLk9umzH
 qysIRxoKrjJTTPkNjZw58xha7w6ICQyG1szqmC21Q3j/8brhIt/8qoRxzi6ghNuwxBanSdwyGA8
 tlbr5KGX1P99KjafeD4NJJLPJv3sNWQTBMLugUfVqO1ZP5vKzaz+s+fqBJHix30x53SbrLtllGt
 gWs/cpx1o/qtgK3a2mSFxejYiaeAGB1FVPL6c5/MJdP3B30ckuRmyKQ9jh1ArL6x7TzRxOLu956
 QZM0imWPVIgMoApipmUCDo4xqDFFHcijuWERXNw3kS4loII50dyoB+U+rOIbomvGalUTXxsmm7Z
 x6Ngqb+h7qJbrltBekw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX9d7LFMYlwnGx
 ETFX+8InSTWrxWo5Z5gE1/ZvA/PKc/5UBsRid05dOE/cAnXCYEDSbqPa/JIkRx/Cxp1GJD9uI+O
 4cemaP0sIAgIY0fFAHdFsCHOaJAguLU=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eee60 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=k4niG6xp1VCxvVHM/Mvj1Q==:17
 a=hN65tFJlujthaZ5p:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=1XWaLZrsAAAA:8 a=CmJMYcYKsVcbLq2nu0IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

Hi Stanley,

This fix is helping as far as it goes with
ufshcd_err_handler Vs __ufshcd_wl_resume

but there is a second, structurally identical bypass that the commit 
didn't touch, in ufshcd_eh_host_reset_handler()
(the SCSI .eh_host_reset_handler callback),

  static int ufshcd_eh_host_reset_handler(struct scsi_cmnd *cmd)
   {
         ...
         if (hba->pm_op_in_progress) {
                 if (ufshcd_link_recovery(hba))
                         err = FAILED;
                 return err;
         }
         ...
   }

This has exactly the same shape:
it calls ufshcd_link_recovery(hba) directly, without taking
hba->host_sem and without going through ufshcd_err_handling_prepare() / 
ufshcd_rpm_get_sync().

Also i would like to know what is the plan for Stable kernels Like
kernel 6.18 ? As same issue is observed there also.

Thanks
Manish

On 16-11-2026 18:23, Peter Wang wrote:
> On Fri, 2026-11-13 at 19:12 +0800, Stanley Jhu wrote:
>> From: Brian Kao <powenkao@google.com>
>>
>> ufshcd_set_dev_pwr_mode() now recovers the link after a START STOP
>> UNIT timeout. ufshcd_err_handler() must not recover the link while a
>> PM callback runs. Its pm_op_in_progress branch still does so when a
>> fatal UIC error arrives during that recovery.
>>
> 
> Hi Stanley,
> 
> Could we just add a check to prevent the concurrency issue
> in ufshcd_link_recovery?
> 
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -1,10 +1,16 @@
>   int ufshcd_link_recovery(struct ufs_hba *hba)
>   {
>   	int ret;
>   	unsigned long flags;
>   
>   	spin_lock_irqsave(hba->host->host_lock, flags);
> +	if (ufshcd_eh_in_progress(hba)) {
> +		spin_unlock_irqrestore(hba->host->host_lock, flags);
> +		dev_info(hba->dev, "%s: link recovery already in
> progress, skipping\n",
> +			 __func__);
> +		return -EBUSY;
> +	}
>   	hba->ufshcd_state = UFSHCD_STATE_RESET;
>   	ufshcd_set_eh_in_progress(hba);
>   	spin_unlock_irqrestore(hba->host->host_lock, flags);
> 
> 
> 
>> @@ -7074,23 +7074,6 @@ static void ufshcd_err_handler(struct
>> work_struct *work)
>>   		 hba->saved_uic_err, hba->force_reset,
>>   		 ufshcd_is_link_broken(hba) ? "; link is broken" :
>> "");
>>   
>> -	if (hba->ufs_device_wlun) {
>> -		/*
>> -		 * Use ufshcd_rpm_get_noresume() here to safely
>> perform link
>> -		 * recovery even if an error occurs during runtime
>> suspend or
>> -		 * runtime resume. This avoids potential deadlocks
>> that could
>> -		 * happen if we tried to resume the device while a
>> PM operation
>> -		 * is already in progress.
>> -		 */
>> -		ufshcd_rpm_get_noresume(hba);
>> -		if (hba->pm_op_in_progress) {
>> -			ufshcd_link_recovery(hba);
>> -			ufshcd_rpm_put(hba);
>> -			return;
>> -		}
>> -		ufshcd_rpm_put(hba);
>> -	}
>> -
>>
> 
> This section of code is used when a UIC error occurs
> before SSU is sent.
> 
> Because the error handler uses link recovery, it will
> recover from the error quickly rather than waiting for
> the 10s SSU timeout. The end user will feel lag because
> the I/O cannot resume for 10s.
> 
> Thanks
> Peter

