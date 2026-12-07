Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4397606A321
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 01:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NxgLamK5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjPTT1XSxz2xlh;
	Mon, 07 Dec 2026 12:22:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796606525;
	cv=none; b=TQiIQwVF+xCHYlXelXpxIKXAj6mnkiU/BEsJeHDyCFuekZXOKSEmtWF6ldOFIAbOZidHyjcBHxMJAt6jBCJ6PhgL9ShSjlI4cqUfvxTuM7hXLr0JlXY7dI6+NHzd7OORvXUvrNSQiHhntuQTP3OB9PAhtD2Gp8H9AdOaHwtaNINBV0fFxeqUGJZj6qhg3blN6Ix99lceNSm6eYnDHlUY3cdtfXx/Ic7AzqvV7RSnqHALWjgGyDwQ7nAbBfNAZ/QSoBcgdd2ml9YZ8ebcXm6Qc4OR59pAjFzw4DkegeE8Yfa9z/qgyJT5ID9D3cnSzlRLWaPPkxfidIHxHG72hyZkQg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796606525; c=relaxed/relaxed;
	bh=D8gCYX/6ClKkM1F3iy4UbXHYcEfs5H8x+38oNYrsEXk=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=jeRp8Nj1YSiZm7QZMB2XRViGGjK6cbW4ckJoBpHBYer1prsevCF6dJ45DxzYeG0qNM9c5KxHwrArNLFbfno7LLwmt6zU8AdbFAnOiDqPxFqVh5y089oLZouLu4LI6Q8VwTVXtzhLnR0TQJuOcrYwj4DUbAOZXIWCD4R1V9VP8HrFpojrN+xpcl1cNw8aXQ0FoCTV9DWNViclxNsA7qUo0ngnsOVyRyT6duQipTqMZ1xbYaNHnaeaHEE98eFU+RQ5LJSih6COyRCMd4cw8Sth6UBK2LatH3onUFrI2nlsDTaQpQumWt/vOfrvrKyZM3ja7Aoyc/M3q+uYPqMLOn0krg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NxgLamK5; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NxgLamK5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjPTS0kxBz2xSN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 12:22:03 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B70UGv73647568;
	Mon, 7 Dec 2026 01:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=D8gCYX
	/6ClKkM1F3iy4UbXHYcEfs5H8x+38oNYrsEXk=; b=NxgLamK5pPK7TY+Icp8H2y
	bsKNFmakKZBPBY+h9Lnnr+MWW8tWk88idbgA2gnRXiVQGZ2R2sUpNXMZbHgL+93W
	lX7FteHWeRkmHSQwYa8+lcQx3xyqzgegIpHXROLxN2uoe5V2+a9/cfN22AzvsChI
	zuG5OQfxRHbwA0axdnAWFV9iEjZ2L/aaaPafOdBWNkyFFFLQfnANxqH9qdd4KWvn
	QokzvwcVUzwddT9exxreqdBhzBMHuo6cjpz24ZjQlWeMu/1wDX/VawMt37HA5E3u
	1ncwrOczKUsvKk09i/2tNnCZD7Nz4ZRnO+A3b+L0LXuan2YiPMYpY4jI5qwGZXjw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7bxa7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 01:21:47 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B70JKHG3144754;
	Mon, 7 Dec 2026 01:21:47 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk38gp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 01:21:47 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B71LjHE58917132
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 01:21:45 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0D6475805A;
	Mon,  7 Dec 2026 01:21:45 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DCB8D58054;
	Mon,  7 Dec 2026 01:21:42 +0000 (GMT)
Received: from [9.61.244.170] (unknown [9.61.244.170])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 01:21:42 +0000 (GMT)
Message-ID: <3dd87ced-1364-47d6-bed4-9054a7e8d410@linux.ibm.com>
Date: Sun, 6 Dec 2026 17:21:42 -0800
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v9 07/13] ibmveth: Add the MQ RX buffer submit
 hypercall
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
        davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
        bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com
References: <20261201190216.62407-8-mmc@linux.ibm.com>
 <179649975684.3148.8777282288439223886@kernel.org>
Content-Language: en-US
From: mingming cao <mmc@linux.ibm.com>
In-Reply-To: <179649975684.3148.8777282288439223886@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMCBTYWx0ZWRfX5BI7zE6aAdy0
 ZiopaaukKmmZAn+XQVUBYqQGWRkcj8jC+TQMrShICmU6sj00hs1M3vmhUuwWj54laViV94Z42sG
 1gejt59qSkuctGZo4gGgiD68vGePdTNM1/4CbviV4RuqznNPxnO36plj7TSVquBre8yY2HawMl8
 gGCc1oQOM29JjY6hcWOb45PIfI+7MTP3HMRXbPSF7nMv5zJwvDAYIUZp1CuiyKf6NlrK2UL4lpM
 5+ElTOUnEUNWOqHo4Xn2KoP2PYAL5Ff3b3jM3cfOypYIVSF2DcqHfBDxNPVBNrCFLfR3EDULhuX
 NTft0I/aSYFdGLjutPJQ4JsssGdhnyl4P1g4Mg1Ujz3Gg7Rs97TLbzk+6uwpWgZtN2UhY3ysMy7
 pfae1/j7Hc5nHlT+hQg0SyQz8Qan0af60hfZMrF5Rtkboex7EdYgipYyy3GQYSuYIf8Lvszvgsx
 ZwCImSFrv4woWqYpWQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMCBTYWx0ZWRfX2xgfB4heQY3/
 5mQt8Yop4CTWX1ddLkOclplAMztYqZAX5CNzutSAIsljku2EdW8VbYLGh5b+XRAud0yl/L/ap4b
 1D+MFX/fqoLpkw+vRUemipRJbrxNvgQ=
X-Proofpoint-GUID: _N21kVj8_8-aFy7-DikSZNvKcjFVn4DT
X-Proofpoint-ORIG-GUID: GC5gqo-fFtcBOIvL6fa-iCwKwwOIAoR5
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b160a2c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=4hO9etltHmefvQRE8pIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070000
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/5/26 11:42 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] ibmveth: race on mq_hfunc and work in ibmveth_reset() and
>    ibmveth_close()
> - [Low] (Baseline: not confirmed.) The concern says the 12-buffer MQ
>    capability in the commit message cannot be reached, because probe sets…
>
> --
>
> ibmveth: Add the MQ RX buffer submit hypercall
>
> This adds ibmveth_add_logical_lan_buffers(). It chooses between the
> legacy RX buffer hcalls and the new H_ADD_LOGICAL_LAN_BUFFERS_QUEUE
> hcall, which packs two addresses per argument for up to 12 buffers per
> call. It also adds reset handling for an unexpected H_FUNCTION from the
> MQ hcall, and splits IBMVETH_MAX_RX_PER_HCALL (now 12) from the legacy
> limit IBMVETH_MAX_RX_REGULAR (8).
>
>> diff --git a/drivers/net/ethernet/ibm/ibmveth.c b/drivers/net/ethernet/ibm/ibmveth.c
>> index 1a9499438930f..cafbed3d15125 100644
>> --- a/drivers/net/ethernet/ibm/ibmveth.c
>> +++ b/drivers/net/ethernet/ibm/ibmveth.c
> [ ... ]
>
>> +	if (adapter->multi_queue) {
>> +		unsigned long buffersznum = (buff_size << 32) | filled;
>> +		unsigned long ioba[IBMVETH_MAX_RX_PER_HCALL / 2] = {0};
>> +		unsigned long handle = adapter->queue_handle[queue_index];
>> +		int i;
>> +
>> +		/* Even descriptors go in the high 32 bits of an ioba word,
>> +		 * odd ones in the low 32 bits.
>> +		 */
>> +		for (i = 0; i < filled && i < IBMVETH_MAX_RX_PER_HCALL; i++) {
> [ ... ]
>
>> @@ -2846,7 +2937,7 @@ static int ibmveth_probe(struct vio_dev *dev, const struct vio_device_id *id)
>>
>>   	if (ret == H_SUCCESS &&
>>   	    (ret_attr & IBMVETH_ILLAN_RX_MULTI_BUFF_SUPPORT)) {
>> -		adapter->rx_buffers_per_hcall = IBMVETH_MAX_RX_PER_HCALL;
>> +		adapter->rx_buffers_per_hcall = IBMVETH_MAX_RX_REGULAR;
> [Severity: Low]
> Can the 12-buffer path in ibmveth_add_logical_lan_buffers() be reached
> with this change?
>
> The commit message says:
>
>      It packs two buffer addresses per argument, so one call carries up
>      to 12 buffers instead of 8.
>
> ibmveth_probe() now sets rx_buffers_per_hcall to either
> IBMVETH_MAX_RX_REGULAR (8) or 1. ibmveth_replenish_buffer_pool() limits
> filled to that value:
>
>      batch = adapter->rx_buffers_per_hcall;
>      ...
>      for (filled = 0; filled < min(remaining, batch); filled++) {
>
> So the MQ hcall never gets more than 8 descriptors here, even after
> multi_queue is set.
>
> The commit message does say nothing sets multi_queue yet. The later
> patch "ibmveth: Enable multi-queue RX" sets rx_buffers_per_hcall to
> IBMVETH_MAX_RX_PER_HCALL when multi_queue is set, which makes the
> 12-buffer path reachable.
>
> That later change is still inside the
> IBMVETH_ILLAN_RX_MULTI_BUFF_SUPPORT branch, though. Without that
> attribute, the MQ hcall posts one buffer per call. That still works,
> but each call carries only one buffer. Is tying MQ batching to the
> legacy multi-buffer attribute intended?
Ah,  This patch does not set multi_queue yet, so replenish still uses
the current 8-buffer batch when firmware has the multi-buffer
attribute, or 1 without it. The later enable-MQ patch raises that
to 12 only when multi_queue is on. Gating the 12-buffer pack on
the same multi-buffer attribute is intended.
>>   		netdev_dbg(netdev,
>>   			   "RX Multi-buffer hcall supported by FW, batch set to %u\n",
>>   			    adapter->rx_buffers_per_hcall);
> [ ... ]
>
>> @@ -1578,8 +1658,19 @@ static void ibmveth_reset(struct work_struct *w)
>>   	rtnl_lock();
>>   
>>   	if (netif_running(netdev)) {
>> +		bool hfunc = READ_ONCE(adapter->mq_hfunc);
>> +		bool give_up = hfunc && adapter->mq_hfunc_reopened;
>> +
>>   		dev_close(netdev);
>> -		dev_open(netdev, NULL);
>> +		/* Firmware that returns MQ H_FUNCTION again after a reopen
>> +		 * would do so on every reopen; leave the device down rather
>> +		 * than close and reopen forever.
>> +		 */
>> +		if (give_up)
>> +			netdev_err(netdev,
>> +				   "MQ buffer add H_FUNCTION again after reset, leaving device down\n");
>> +		else if (!dev_open(netdev, NULL))
>> +			adapter->mq_hfunc_reopened = hfunc;
>>   	}
>>   
>>   	rtnl_unlock();
> [Severity: Medium]
> Can the give-up logic in ibmveth_reset() be defeated when more than
> one replenish attempt sees H_FUNCTION?
>
> ibmveth_replenish_task() keeps walking the remaining active pools
> after ibmveth_replenish_buffer_pool() has set mq_hfunc and called
> schedule_work() for one of them. The next pool hits H_FUNCTION too and
> calls schedule_work() again. Once multi_queue is enabled later in the
> series, every RX queue's poll can do the same.
>
> The workqueue clears the pending bit before ibmveth_reset() runs.
> Suppose one of those later schedule_work() calls lands while
> ibmveth_reset() is waiting for rtnl_lock(), or is in napi_disable()
> via dev_close() -> ibmveth_close() -> ibmveth_cleanup_rx_interrupts().
> Then adapter->work is queued again. Nothing in ibmveth_close() cancels
> it, so a second ibmveth_reset() runs as soon as the first one drops
> rtnl.
>
> The flag handling doesn't cope with that.
>
> First, an H_FUNCTION can be lost. ibmveth_reset() samples mq_hfunc
> before dev_close(), while NAPI is still running. ibmveth_close() then
> clears mq_hfunc and mq_hfunc_reopened once NAPI is stopped. So an
> H_FUNCTION recorded between the sample and the return from
> napi_disable() is lost.
>
> Second, the stale reset clears the give-up state. In the second
> reset, the reopened device's first poll may not have reached the MQ
> hcall yet (threaded NAPI, deferred softirq). In that case hfunc reads
> false and give_up is false. The device is closed and reopened again,
> and mq_hfunc_reopened is set back to false. The next H_FUNCTION then
> starts the cycle over. The device can keep bouncing instead of being
> left down after one retry.
>
> So the outcome of the reset depends on how NAPI polls and work
> execution interleave, not on one serialised decision. This is the
> flag-as-synchronization pattern that tends to break.
>
> Would something along these lines work?
>
> - Stop the pool loop in ibmveth_replenish_task() once mq_hfunc is
>    set.
> - Schedule the reset only on the false-to-true transition of
>    mq_hfunc.
> - Make the give-up decision in ibmveth_reset() after dev_close() has
>    quiesced NAPI, so no poll can still be writing mq_hfunc.
>
> How should the flags be cleared? Clearing them unconditionally in
> ibmveth_close() also wipes the state the reset path depends on.
> Should only the reset path, or a user-initiated close, clear them?


Yes, that interleaving is possible if
H_ADD_LOGICAL_LAN_BUFFERS_QUEUE returns H_FUNCTION after probe has
enabled multi-queue mode, and more than one replenish path queues the
reset work.

That condition should not happen on PowerVM. Once the partition uses
multi-queue, PowerVM blocks migration to a host without multi-queue
support, so the MQ buffer-add hcall should not disappear underneath the
driver. If firmware did return H_FUNCTION anyway, the failure mode here
is repeated resets, not memory corruption or data corruption.

The state machine can still be tightened: stop the pool loop once
mq_hfunc is set, schedule the reset only on the false-to-true
transition, and make the give-up decision after dev_close() has stopped
NAPI. I can send that as a follow-up.


Thanks,

Mingming


