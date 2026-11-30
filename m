Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00CC606A320
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0JLZqf1r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdN6M3cgcz2xRm;
	Mon, 30 Nov 2026 23:06:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796040395;
	cv=none; b=WwJi51Da3zRn+HYPI98IU7lLAKDasU65bSa2kt/h3DaGjfcU1Gf03uVkpgBej2O4whYnP+/t5OoV8RZKmyZBK1yF0hFrTFOLPDmGbaciv+fhCWnExiHLVgsa73w4XD3umllkyMWY58rCw7YO+7IOLs+9yhlT5u4vEt17vkqq98ADpXHxLdxNIRRyxBboDiZsb1ckOZtg/9lDVHr7nyMK0KAyi95TCXM9An1pvh+j/uDtPkl2OrBIPnFVkWe7q1F2aelfUH+GbVH6Pe4/Uoz6AJ+BBNB/SkoTgWDqSxIGnDvOgb90tNG5PwzqfvNZTKH47WsB4un9VsQl32rGdln5Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796040395; c=relaxed/relaxed;
	bh=sBLLIVr4+ZiOt5n5i/nd/YwN4f+wcbjem7LvydFkRx0=;
	h=Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Ef5ib722h8I8OQzkCSIMLQEEpxL7X8H04XTrSduG31qr02cvXMvEAmxDnTK/KU2THTK2uY+vufPdizYsZMGYRuj5Zg3jpaBfA7pRfttFxv0+U19NdxHSVxAe8m23rd7Rf5L8hX26DhXsSaN7RcCyMIF5mBy9vJ3MWNIZTJ1XJVCi0/IDGMr4fU4ZTrvbW+5lxADC5/5gpxNsc8xa74gW4/7pvXN6+olYZbfOdUZbsBoFCbwmatSJSWiuCcGhMTN1broxzM1yCIQiS5k8XV0dp1P5A+Bj8MohRqCZR7t6FH9QjlZydMrBOEUm0CGvTFXJ9/bDjYm8GM4aFRI9r6JCog==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=microchip.com; dkim=pass (2048-bit key; unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0JLZqf1r; dkim-atps=neutral; spf=pass (client-ip=68.232.153.233; helo=esa.microchip.iphmx.com; envelope-from=prvs=78763810b=daniel.machon@microchip.com; receiver=lists.ozlabs.org) smtp.mailfrom=microchip.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0JLZqf1r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=microchip.com (client-ip=68.232.153.233; helo=esa.microchip.iphmx.com; envelope-from=prvs=78763810b=daniel.machon@microchip.com; receiver=lists.ozlabs.org)
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdN6L47wyz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 23:06:34 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796040394; x=1827576394;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YGDgU9Jbx4pwEys+wjhFuslIDLRdGIPxaMQT2Q/Zrwc=;
  b=0JLZqf1r34H3gr278FxoFDY/tgM+96TnfvQAFC620zpCnHRzpNDXu8Ao
   vYvG2FPN1n733ddJCqpmw8EcgnsSUavO+B2ymBYlXYa6sZJy4cqxLv7qR
   8hL0mThMg++flUT6T8VPcn9B3vJojhkFlP1HcMqElMWMHT0tJCGYqFQWV
   Sdq6H5a8Y/L45+JZZ04CTv5jBFrnSgyKMxESilKvKZ1fF/K6gwwQqw9k1
   gv7HT/FH4aSxUlBLfZqbKPbGnID3EcTibIMyYbDDuGPxWY/Oe9RagrEXP
   613O3Lb640GEhLtBM0REBVomxAV0QPpYJKw20zrzxGlU2ct2KuBNQ4Wkk
   g==;
X-CSE-ConnectionGUID: wQ67l5CbQ4KsBERkoUrcwA==
X-CSE-MsgGUID: dQsgbSkURkeAkAITDhZLjA==
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="78063844"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 05:06:31 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 30 Nov 2026 05:06:31 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 30 Nov 2026 05:06:27 -0700
Date: Mon, 30 Nov 2026 13:06:26 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Mingming Cao <mmc@linux.ibm.com>
CC: <netdev@vger.kernel.org>, <nnac123@linux.ibm.com>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <linuxppc-dev@lists.ozlabs.org>, <horms@kernel.org>,
	<davemarq@linux.ibm.com>, <haren@linux.ibm.com>, <ricklind@linux.ibm.com>,
	<bjking1@linux.ibm.com>, <shaik.abdulla1@ibm.com>
Subject: Re: [PATCH net-next v2 1/2] ibmveth: drop TX on a queue whose long
 term buffer was freed
Message-ID: <20261130120626.ovmsqipllen2vsng@DEN-DL-M70577.microsemi.net>
References: <20261123075102.2962-1-mmc@linux.ibm.com>
 <20261123075102.2962-2-mmc@linux.ibm.com>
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
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261123075102.2962-2-mmc@linux.ibm.com>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> ibmveth_set_channels() frees the TX long term buffer (LTB) of every
> queue it removes and then wakes all TX queues. A sender that picked
> its queue before the shrink, such as AF_PACKET with
> PACKET_QDISC_BYPASS or pktgen, can call ibmveth_start_xmit() on a
> removed queue after that, and memcpy() into a NULL LTB.
> 
> Read the LTB pointer once and drop the packet if it is NULL.
> 
> Stop TX with netif_tx_disable() instead of netif_tx_stop_all_queues(),
> so a sender already in ibmveth_start_xmit() has left before
> set_channels() allocates, maps or frees an LTB. On a grow, that
> sender could otherwise see a new LTB before it is DMA mapped, or one
> that the failure path frees again.
> 
> Map a new LTB before publishing its pointer with WRITE_ONCE(), and
> leave the pointer NULL if the mapping fails, so a sender can only see
> an LTB that is fully set up.
> 
> Wake the queues under netif_tx_lock_bh(). The LTB updates run with no
> txq lock held, and a sender that sees DRV_XOFF clear under its txq
> lock is not otherwise ordered against them. Taking every txq lock
> before the wake makes it see the cleared pointer on a shrink and the
> new pointer and DMA address on a grow.
> 
> This came up during review of the ibmveth multi-queue series. It was
> not reproduced; the fix is based on analysis of the code paths.
> 
> Fixes: 10c2aba89cc0 ("ibmveth: Ethtool set queue support")
> Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
> ---
> Changes in v2:
> - wake the TX queues under netif_tx_lock_bh() (Sashiko)
> - publish the LTB pointer only after it is mapped (Sashiko)
> 
>  drivers/net/ethernet/ibm/ibmveth.c | 37 +++++++++++++++++++++---------
>  1 file changed, 26 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/net/ethernet/ibm/ibmveth.c b/drivers/net/ethernet/ibm/ibmveth.c
> index 05d6b60cd187..09eb5bcb306f 100644
> --- a/drivers/net/ethernet/ibm/ibmveth.c
> +++ b/drivers/net/ethernet/ibm/ibmveth.c
> @@ -599,7 +599,7 @@ static void ibmveth_free_tx_ltb(struct ibmveth_adapter *adapter, int idx)
>  	if (!ptr)
>  		return;
>  
> -	adapter->tx_ltb_ptr[idx] = NULL;
> +	WRITE_ONCE(adapter->tx_ltb_ptr[idx], NULL);
>  	dma_unmap_single(&adapter->vdev->dev, adapter->tx_ltb_dma[idx],
>  			 adapter->tx_ltb_size, DMA_TO_DEVICE);
>  	kfree(ptr);
> @@ -607,25 +607,25 @@ static void ibmveth_free_tx_ltb(struct ibmveth_adapter *adapter, int idx)
>  
>  static int ibmveth_allocate_tx_ltb(struct ibmveth_adapter *adapter, int idx)
>  {
> -	adapter->tx_ltb_ptr[idx] = kzalloc(adapter->tx_ltb_size,
> -					   GFP_KERNEL);
> -	if (!adapter->tx_ltb_ptr[idx]) {
> +	void *ptr;
> +
> +	ptr = kzalloc(adapter->tx_ltb_size, GFP_KERNEL);
> +	if (!ptr) {
>  		netdev_err(adapter->netdev,
>  			   "unable to allocate tx long term buffer\n");
>  		return -ENOMEM;
>  	}
> -	adapter->tx_ltb_dma[idx] = dma_map_single(&adapter->vdev->dev,
> -						  adapter->tx_ltb_ptr[idx],
> +	adapter->tx_ltb_dma[idx] = dma_map_single(&adapter->vdev->dev, ptr,
>  						  adapter->tx_ltb_size,
>  						  DMA_TO_DEVICE);
>  	if (dma_mapping_error(&adapter->vdev->dev, adapter->tx_ltb_dma[idx])) {
>  		netdev_err(adapter->netdev,
>  			   "unable to DMA map tx long term buffer\n");
> -		kfree(adapter->tx_ltb_ptr[idx]);
> -		adapter->tx_ltb_ptr[idx] = NULL;
> +		kfree(ptr);
>  		return -ENOMEM;
>  	}
>  
> +	WRITE_ONCE(adapter->tx_ltb_ptr[idx], ptr);
>  	return 0;
>  }
>  
> @@ -1195,7 +1195,7 @@ static int ibmveth_set_channels(struct net_device *netdev,
>  	/* We have IBMVETH_MAX_QUEUES netdev_queue's allocated
>  	 * but we may need to alloc/free the ltb's.
>  	 */
> -	netif_tx_stop_all_queues(netdev);
> +	netif_tx_disable(netdev);
>  
>  	/* Allocate any queue that we need */
>  	for (i = old; i < goal; i++) {
> @@ -1229,7 +1229,12 @@ static int ibmveth_set_channels(struct net_device *netdev,
>  			ibmveth_free_tx_ltb(adapter, i - 1);
>  	}
>  
> +	/* netif_tx_lock() takes each txq lock, so a sender that then sees
> +	 * DRV_XOFF clear under its txq lock also sees the LTB updates above.
> +	 */
> +	netif_tx_lock_bh(netdev);
>  	netif_tx_wake_all_queues(netdev);
> +	netif_tx_unlock_bh(netdev);
>  
>  	return rc;
>  }
> @@ -1304,6 +1309,16 @@ static netdev_tx_t ibmveth_start_xmit(struct sk_buff *skb,
>  	union ibmveth_buf_desc desc;
>  	int i, queue_num = skb_get_queue_mapping(skb);
>  	unsigned long mss = 0;
> +	void *ltb;

nit: this same pointer is called 'ptr' in ibmveth_allocate_tx_ltb, and here it
is 'ltb'. I think the latter fits better.

> +
> +	/* A sender that picked its queue before ethtool -L shrank the TX
> +	 * queues can get here after that queue's LTB was freed.
> +	 */
> +	ltb = READ_ONCE(adapter->tx_ltb_ptr[queue_num]);
> +	if (unlikely(!ltb)) {
> +		netdev->stats.tx_dropped++;
> +		goto out;
> +	}
>  
>  	if (ibmveth_is_packet_unsupported(skb, netdev))
>  		goto out;
> @@ -1359,13 +1374,13 @@ static netdev_tx_t ibmveth_start_xmit(struct sk_buff *skb,
>  		netdev->stats.tx_dropped++;
>  		goto out;
>  	}
> -	memcpy(adapter->tx_ltb_ptr[queue_num], skb->data, skb_headlen(skb));
> +	memcpy(ltb, skb->data, skb_headlen(skb));
>  	total_bytes = skb_headlen(skb);
>  	/* Copy frags into mapped buffers */
>  	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
>  		const skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
>  
> -		memcpy(adapter->tx_ltb_ptr[queue_num] + total_bytes,
> +		memcpy(ltb + total_bytes,
>  		       skb_frag_address_safe(frag), skb_frag_size(frag));
>  		total_bytes += skb_frag_size(frag);
>  	}
> -- 
> 2.50.1 (Apple Git-155)
> 

