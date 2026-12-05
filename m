Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CE1606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 19:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHf8ItsW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhf0Q47cYz30V2;
	Sun, 06 Dec 2026 06:42:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796499766;
	cv=none; b=fbRIcZPxybjutqCsYYPwAVLlt3xujqmVW9QC9bIH4082iiBtw5Vb6/TEbPmOehPTLnvyx2gzQw3B6DjLhg52l6Nx5GQr7GETgtgifWqIvI1RcG628XZ4of05kVTa3Pc/kBnNa4TFHKCOmFE6RfQ/PmpAtOZBhVJ3SEAss5XgdKOnTKKPf+FyBv5PLZzBM2njBuERBKDh41wHkisuaNe9XqG2Qo0Xd1tJddV2uVonlzS7V8crQthp/LCQoIVbbHO2aYY6F8z6VzKuV9rA2iHh7BR2EXLjXFQBJfHFlynwT6yRIN7LiRjv0+w38xwzNfdxDE7ruRVTUAp//xJ2LlkjUw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796499766; c=relaxed/relaxed;
	bh=hcSs6T9s6B3CijUtHiPED85xwjdnS2OOVhvPw5K+PBg=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=GvPawM3drBYQS/sGUDnJeG+R7hftH7MsTkMry5g+pwLw5uHfNTdvV8rHDmXu4RKvHwRUKHmYvnC5U+KB5k1/hjFD/GHumlTbww72rYcyiVH+kk77LLsTysLiZ0IlElASvWgYItoXWpOQ7ZRHDNvL+m6D7BKFu26FiQuGf4CDM8XJWz6ubhBtguDVu7myZOKpuinQhcWBBunGs4l4UaQoxstu4Wn+0u9GY3pMFgmboCWIS0mWpCQYjCiE53YutfH38zy5U0ASx+9b4KZqLkcGQN8JDYdZgflv6sdSM1n1tbXUoTFHj3ySP0F2aX6Ags9WDUVHl9YXQ0+65+W9M9X8wA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHf8ItsW; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHf8ItsW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhf0N22ngz2yS0
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 06:42:44 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 340F360142;
	Sat,  5 Dec 2026 19:42:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7A831F0092B;
	Sat,  5 Dec 2026 19:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796499761;
	bh=hcSs6T9s6B3CijUtHiPED85xwjdnS2OOVhvPw5K+PBg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LHf8ItsWpkD2d6BUL5pDhRKNOZE6ZEYwSjki21LqHqnjzh1HnrJgiBPzZn0BI8Zel
	 clObW8NU40bsnxinBoMU8TuqtWe7TpJVCSJZZTrTc4HfZYpJZrQYtyZoh/R/fZf9c4
	 cqEAw61AoFfE/EaNl+80Hj/LbFbmpqV8DnOpBP5876h+H70ZqeRzloB0o6VcFAgIEG
	 r3Iu11zXgumHzXyztTwe48ZbnsgG5BgbsO4qaQUdRnY+NIZyl+wf/p8tIadcUpwRoN
	 Zn7I6NVvT0GAfUqeoeDXwSY0aYdm+GeAJS9pcJQZ+hdVioCmUxKLTyPUNFnc26qy9m
	 2htuzvAxoyhEw==
Subject:
 Re: [PATCH net-next v9 13/13] ibmveth: Allow changing the RX queue count
From: netdev-bot+sashiko@kernel.org
To: mmc@linux.ibm.com
Cc: netdev@vger.kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linuxppc-dev@lists.ozlabs.org, horms@kernel.org, davemarq@linux.ibm.com,
 haren@linux.ibm.com, ricklind@linux.ibm.com, bjking1@linux.ibm.com,
 shaik.abdulla1@ibm.com, willemb@google.com
Date: Sat, 05 Dec 2026 19:42:40 +0000
Message-ID: <179649976030.3148.10183919613130315002@kernel.org>
In-Reply-To: <20261201190216.62407-14-mmc@linux.ibm.com>
References: <20261201190216.62407-14-mmc@linux.ibm.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says "A queue count change is logged with the
  old and new counts", but the code only logs when the RX count changes.

--

ibmveth: Allow changing the RX queue count

This commit lets ethtool -L change the RX queue count on multi-queue
firmware (1 to 16 queues). A running device is closed and reopened to
apply the new counts, with a fallback to the old counts and the reset
work if the reopen fails. Queue count changes are also logged.

> diff --git a/drivers/net/ethernet/ibm/ibmveth.c b/drivers/net/ethernet/ibm/ibmveth.c
> index 20cb9202b7d3f..87ce6bcda4721 100644
> --- a/drivers/net/ethernet/ibm/ibmveth.c
> +++ b/drivers/net/ethernet/ibm/ibmveth.c

[ ... ]

> @@ -2144,11 +2147,90 @@ static void ibmveth_get_ethtool_stats(struct net_device *dev,
>  static void ibmveth_get_channels(struct net_device *netdev,
>  				 struct ethtool_channels *channels)
>  {
> +	struct ibmveth_adapter *adapter = netdev_priv(netdev);
> +
>  	channels->max_tx = ibmveth_real_max_tx_queues();
>  	channels->tx_count = netdev->real_num_tx_queues;
>  
> -	channels->max_rx = netdev->real_num_rx_queues;
>  	channels->rx_count = netdev->real_num_rx_queues;
> +	channels->max_rx = adapter->multi_queue ?
> +			   IBMVETH_MAX_RX_QUEUES : channels->rx_count;
> +}
> +
> +/* Called with the device closed: open() sizes the RX queues and the TX
> + * LTBs from these counts.
> + */
> +static int ibmveth_set_queue_counts(struct net_device *netdev,
> +				    unsigned int rx, unsigned int tx)
> +{
> +	struct ibmveth_adapter *adapter = netdev_priv(netdev);
> +	unsigned int old_rx = adapter->num_rx_queues;
> +	unsigned int old_tx = netdev->real_num_tx_queues;
> +	int rc;
> +
> +	rc = netif_set_real_num_queues(netdev, tx, rx);
> +	if (!rc) {
> +		adapter->num_rx_queues = rx;
> +		if (old_rx != rx || old_tx != tx) {
> +			if (adapter->multi_queue)
> +				netdev_info(netdev,
> +					    "queues %08x: RX %u -> %u, TX %u -> %u\n",
> +					    adapter->vdev->unit_address,
> +					    old_rx, rx, old_tx, tx);
> +			else if (old_tx != tx)
> +				netdev_info(netdev,
> +					    "queues %08x: TX %u -> %u (RX 1)\n",
> +					    adapter->vdev->unit_address,
> +					    old_tx, tx);

[Severity: Low]

Can this non-MQ branch ever run?

Without MQ, ibmveth_get_channels() above sets max_rx to the current
rx_count, which is 1. The ethtool core rejects an rx_count above max_rx.
It also rejects an rx_count of 0 when combined_count is 0.

So on a non-MQ adapter, rx always equals adapter->num_rx_queues, and
ibmveth_set_channels() never reaches ibmveth_set_queue_counts():

	if (rx != adapter->num_rx_queues) {
		if (adapter->opened)
			return ibmveth_reopen_with_counts(netdev, rx, goal);
		return ibmveth_set_queue_counts(netdev, rx, goal);
	}

There is a related point in the commit message, which says:

  A queue count change is logged with the old and new counts.

A TX-only change such as "ethtool -L <dev> tx N" resubmits the current
rx_count, so it skips the block above. It takes the existing live TX
path in ibmveth_set_channels(), which calls
netif_set_real_num_tx_queues() and logs nothing.

Should the commit message or the logging be adjusted so they match, and
can the unreachable non-MQ branch be dropped?

> +		}
> +	}
> +	return rc;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201190216.62407-1-mmc%40linux.ibm.com

