Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3BA606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 01:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ej5eVe9J
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjP010Nb3z2y7r;
	Mon, 07 Dec 2026 12:00:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796605200;
	cv=none; b=IrHxae+oKaTl3Nj+DZ27T6+8Kg5dBqj0KwfRn1hn65umkIBBLgeJs8xmhgNB1BVjsDnNiAkE8jcg/bg+UrZ1CFVE++DlZCZfd9YkS5pJKmDlhTAg6Gk8Cqek0yvTE2vDc+cPLp0gP9D12usq80uplS5MAKNOwrotEm7YSAKIj3NSDxgxgm6lqFEhQ0cb04cdkxJ7TjfFnngjk+qsKW+jbN01UvOq6+a1YNhlfUJmZfLlg0dkUHt6j1891FerdetAEzdSa/GsPfy1s0Jk+62wQ1xDFcj7eq/w0RBdRz8VOfJOy8PE1gb6NH2wxYwsaPp8JmfBxQqCtVWsVRv5GVUOug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796605200; c=relaxed/relaxed;
	bh=8Uuh494+FlQIas96IrEDyUQzdHcDRFEoAbQ9d4DXozs=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=MWy0ShX4+SdtW7wToS9oQhXVMNQIj7Ca3VDcCUj9HvJME5kfAqk+PmYkUIaTu6GlbS2CfkxM/pxK2/kuWNTZUkvNZM2bODbeN2dPlfNKfHPEj8iATYg013LZNLIOgf+//tvSBrzqpbNVzVw+ABt2a87SHuQMNz4pyZ1Bb3U1uYiQ18ry+R1TYq8sv5IzPsi0KYr/dlDDPNjMXQTZpe8kPlY6fN6Bi5ZfuEala88XcIaDd9J7cwQ95WzQqjXyT1c1PLwP+LFuqDO8Iho/XbiCTNs/CIWPlolcYJJwuQX/6wdHVuAHPelKUSD9PIeTSHxosyiJHcYW3Iy0Gm1XKrmMzw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ej5eVe9J; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ej5eVe9J;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjNzz6YD1z2xqt
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 11:59:59 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B70UR29718577;
	Mon, 7 Dec 2026 00:59:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=8Uuh49
	4+FlQIas96IrEDyUQzdHcDRFEoAbQ9d4DXozs=; b=ej5eVe9JaanwQ/wxC0e9Cw
	Etmqzxhx7bUhDQeHbba6ic8Xcl6GSBkLl6J3h5AcsEbD6bNT4giMC1/srUO0/5yA
	mms2lIoL8uKVaHVsDAt10HPzUe+9IlTOPwDsESZB3qJgfiy/opPi6skU6GRHKbtk
	qyCzcbyxmdN5KgvvaaUmnEKBVB/ZdMUK1vQIu0SaiB3Sc46OkTb/REEJ6rQ3dRf/
	P/2Zoe10UiYJjayt4KKSDFKoLiX7dqDXHY1rSyg+xST5bCgQFETzHtnVDklXlF4b
	pVurOyTcuYNoDqwdw3l+ZXSwmmwmYNV0aMvhdzP6TjuSmGQyhXXAHfxppLnJOk4Q
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c6r0j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 00:59:40 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B70JCQn587614;
	Mon, 7 Dec 2026 00:59:39 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gu0rm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 00:59:39 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B70xceJ28705378
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 00:59:38 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F1ABE5805F;
	Mon,  7 Dec 2026 00:59:37 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CF0B358054;
	Mon,  7 Dec 2026 00:59:35 +0000 (GMT)
Received: from [9.61.244.170] (unknown [9.61.244.170])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 00:59:35 +0000 (GMT)
Message-ID: <6fd02a17-207e-4427-b9ed-b3ee7240ad77@linux.ibm.com>
Date: Sun, 6 Dec 2026 16:59:35 -0800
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
Subject: Re: [PATCH net-next v9 05/13] ibmveth: Register subordinate RX queues
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
        davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
        bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com
References: <20261201190216.62407-6-mmc@linux.ibm.com>
 <179649975501.3148.9601292630063618554@kernel.org>
Content-Language: en-US
From: mingming cao <mmc@linux.ibm.com>
In-Reply-To: <179649975501.3148.9601292630063618554@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b1604fd cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=obabalB3z-T1mEotEmAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ccUaeGebyEoB2jdMapN0hqMcRXdgqxHy
X-Proofpoint-GUID: 2ayTIkl0DfVk-qllLS_WYoNiMFGf9nCB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA3MCBTYWx0ZWRfXwDHe9d77Ef/A
 sSEgE6vos4Oe+1TSZIccCT79affks/EE9Vks3wSyhLgJxuPKNHP1r8scvqJ7G64qxhs3lg+BIy0
 3rJ4vMbOttY50FKdbHSqNl6Me8iShCY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA3MCBTYWx0ZWRfX+aRrEhbBvuDm
 saWKedniuAEoIb+nVUzvwmK6xBweyOIHn37Y9hvg4/aeoQjoKvlUmeO3jNNIQa7w85R4pzvdODh
 eCJplPueFVf59M4pCL2QMgDJHmNULrSv6cotPlZObJReCdneQi/FnWkTb6zmnxg9pKFdJ2gvigk
 f9nflF5y5ds9hN23WABS6pQPLaXYed25U4GPQtRophLvNrgV5r8zQDW55pk+DuQFkGOdbDdCCMr
 SId+EaBSA3rxvZkwBrU9j4C+Q6ClHWx9W8YCvo5piESgKYsvNLGPDFDlF/PcJyaR7ZubJHNVCYh
 vWyFAzAM34zu5sS1x3DPOoKFp7v0BQWXglCq+bUbgiOq5352Lqap6f3gGQQLmmfB7KJY+shwrFi
 PCxO1LoOIHcVXTA1jeF+id59Snq8a7YJyhMbx2/eQBM0hndNsrwEPIMe5RFDx3Yw5lFBSyhGTdK
 XTXfkBTO0txKE2HKrJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060070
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
> - [Medium] In MQ mode, ibmveth_free_all_queues()
>    (drivers/net/ethernet/ibm/ibmveth.c) calls ibmveth_leak_rx_memory()…
> - [Low] ibmveth_leak_rx_memory() in drivers/net/ethernet/ibm/ibmveth.c
>    prints adapter->num_rx_queues, which struct ibmveth_adapter declares…
>
> --
>
> ibmveth: Register subordinate RX queues
>
> This patch prepares for multi-queue RX. In multi-queue mode it registers
> RX queues 1..N-1 with H_REG_LOGICAL_LAN_QUEUE after queue 0 and maps each
> queue's interrupt. It also leaks the RX memory, instead of freeing it,
> when H_FREE_LOGICAL_LAN fails with anything other than H_PARAMETER.
>
>> diff --git a/drivers/net/ethernet/ibm/ibmveth.c b/drivers/net/ethernet/ibm/ibmveth.c
>> index 236992ded33a9..5783c0ce34a35 100644
>> --- a/drivers/net/ethernet/ibm/ibmveth.c
>> +++ b/drivers/net/ethernet/ibm/ibmveth.c
> [ ... ]
>
>> @@ -1228,12 +1258,49 @@ static long ibmveth_register_logical_lan(struct ibmveth_adapter *adapter,
>>   	return rc;
>>   }
>>   
>> +/**
>> + * ibmveth_leak_rx_memory - Keep the RX memory PHYP may still own
>> + * @adapter: ibmveth adapter structure
>> + *
>> + * Forgets each queue's ring, buffer list and pool buffers and the filter
>> + * list without unmapping or freeing them, so the free paths skip them
>> + * and their TCEs are not reused by later mappings.
>> + */
>> +static void ibmveth_leak_rx_memory(struct ibmveth_adapter *adapter)
>> +{
>> +	struct ibmveth_buff_pool *pool;
>> +	int i, j;
>> +
>> +	netdev_err(adapter->netdev, "leaking RX memory of %d queues\n",
>> +		   adapter->num_rx_queues);
> [Severity: Low]
> This isn't a bug, but num_rx_queues is declared as unsigned int in struct
> ibmveth_adapter. Should this be %u instead of %d?
>
>> +
>> +	for (i = 0; i < adapter->num_rx_queues; i++) {
>> +		adapter->rx_queue[i].queue_addr = NULL;
>> +		adapter->buffer_list_addr[i] = NULL;
>> +		adapter->buffer_list_dma[i] = 0;
>> +		for (j = 0; j < IBMVETH_NUM_BUFF_POOLS; j++) {
>> +			pool = &adapter->rx_buff_pool[i][j];
>> +			pool->free_map = NULL;
>> +			pool->dma_addr = NULL;
>> +			pool->skbuff = NULL;
>> +		}
>> +	}
>> +	adapter->filter_list_addr = NULL;
>> +	adapter->filter_list_dma = 0;
>> +}
> [ ... ]
>
>> @@ -1243,6 +1310,68 @@ static void ibmveth_free_all_queues(struct ibmveth_adapter *adapter)
>>   	if (lpar_rc != H_SUCCESS)
>>   		netdev_err(adapter->netdev,
>>   			   "h_free_logical_lan failed: %ld\n", lpar_rc);
>> +
>> +	if (lpar_rc != H_SUCCESS && lpar_rc != H_PARAMETER &&
>> +	    adapter->multi_queue)
>> +		ibmveth_leak_rx_memory(adapter);
>> +}
> [Severity: Medium]
> Can this abandoned RX memory ever be reclaimed?
>
> ibmveth_leak_rx_memory() clears these fields:
>
>    - rx_queue[i].queue_addr
>    - buffer_list_addr[i] and buffer_list_dma[i]
>    - each pool's free_map, dma_addr and skbuff arrays
>    - filter_list_addr and filter_list_dma
>
> The driver keeps no other record of them. The rings, buffer list pages,
> filter page and every pool skb therefore stay allocated and DMA mapped
> until reboot.
>
> On the next open(), ibmveth_register_logical_lan() fails against the
> still-registered LAN, so it frees the LAN and retries:
>
> 	if (rc != H_SUCCESS && try_again) {
> 		rc = ibmveth_free_logical_lan(adapter);
>
> 		try_again = 0;
> 		goto retry;
> 	}
>
> If that free succeeds, PHYP no longer owns the old memory. Nothing goes
> back to unmap and free it.
>
> Could these leaks also pile up?
>
> ibmveth_close() calls ibmveth_free_all_queues() on every close/open pair.
> These pairs come from ibmveth_reset(), the MTU change, pool sysfs,
> set_csum and set_tso paths. The open() error paths (err_unregister and
> out_unregister_queues) call it too.
>
> Each later H_FREE_LOGICAL_LAN failure would abandon another full set of RX
> memory, and nothing limits the total. Once "ibmveth: Enable multi-queue
> RX" is applied, that commit's message puts this at about 270 MB for 8
> queues. The held TCEs would also shrink the space left for later
> dma_map_single() calls in replenish and TX LTB setup.
>
> The commit message says PHYP fails H_FREE_LOGICAL_LAN only with
> H_PARAMETER. If so, this path is dead, but the driver cannot check that.
> multi_queue is not set in this commit, so the path only becomes reachable
> later in the series. The logic is the same at the end of the series.
>
> The commit message says the leak is intended:
>
>    MQ mode then leaks the RX memory, still mapped, so whatever PHYP still
>    writes lands in memory nothing else uses.
>
> Should it also say that this memory is never reclaimed and that repeated
> close/open cycles can leak more sets?


Thanks for the review.

The leak is intentional. If H_FREE_LOGICAL_LAN fails with anything
other than H_PARAMETER, PHYP may still own the queues and DMA into
their buffers. Freeing or unmapping that memory would let PHYP write
into pages the kernel has already reused, so leaving it alone is the
safer choice.

In practice this should not run. PowerVM is expected to fail this hcall
only with H_PARAMETER, when no LAN is registered. The single-queue
driver has always logged a failed free and released the memory anyway,
and we have not seen that go wrong.

To leak more than one set, firmware would have to fail the free again
on a later close, so the device is already in a firmware error path.

Thanks

Mingming


