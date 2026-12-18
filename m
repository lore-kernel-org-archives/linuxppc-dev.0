Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B17606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 17:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mllvgkay
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrZHC2sgTz3bs2;
	Sat, 19 Dec 2026 04:23:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797614583;
	cv=none; b=jsPrAtUSlyWuuQqRFp8gxHLqy0LsrTb534PgxhqGrdDfNuBh2c4LLFHloosnAThb5kgJ517IRHiaxecuPqPFUUejuOsMUyO7Yr/xo/AY3Ejh0uP/aMmqohsg0qpmDqhqV9V2gW6N7MKbJAqSeScr3qAaCOVLssb6Vk6bC9KI5loEaeYGGFN08OCZs5BKm5cnMW8l2TNuH9gBfWzlkrS0CohxqEqH8iVyBo92gns7TrL/iW8jE2RnBeZAfaXPcHheUCcNlU6B0w/pQt8BCgTigvUWZqG6A593hQ0iK8bVSfIn8H9FwJQ1lXC0uXyg00biIjQ0BLE5s5CScqF6B2SVgw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797614583; c=relaxed/relaxed;
	bh=qiN/OoXMU614PhRh1UHgCl+YmxMr5iRZvOADKkzWwXs=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=DWSAXKgQBh345Epr+/gN9AhHhVbZLUYsArUYRikFUWYEmpNyVuLNmuFIBhKYwI+G0sbFbs2tzHKIQlPlKrRz2Afh93mSjoJZVIFb7bbDxlEugkxS+S8RQFeO0ucc6DOOBpkC2VuuHSgk9Zt6CggGYA2aOhGO7dNCf7bWMiJZlZJK0v6Zq1T3/GuM0+WpEGnWh9wAQ2MZF3X3BWevy3Y8qtCBlHC0oxkbGzuk8zMkVgS6CuZ2pN2THuENJbXyD/uZj5BEaie+99pW16nzhM3eMp1f0d+/TwONXq5CM/3sGmG/+Dk69JHf8vadfVnASOrPIRzjVwNdQADpuB5QcDMfsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mllvgkay; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mllvgkay;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrZHB2md6z3bqZ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 04:23:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DAB244046C;
	Fri, 18 Dec 2026 17:22:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E221F000DD;
	Fri, 18 Dec 2026 17:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614579;
	bh=qiN/OoXMU614PhRh1UHgCl+YmxMr5iRZvOADKkzWwXs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MllvgkayY2J537Rn81nhqzTxpl8TOBufhUkp3B/LXCHfcB0dhr8G5kP5gW7WxM2OJ
	 oPGiDcKSrrPQPb+7E+ZL08/yMy1ktD7JX3Vf7bjg7oWphY/9T9/x2HPKlbS+1tF5Ju
	 I/nM0Kie9H5HP9j23du8jBbE2TsEKFL1AUUDgWoC2u4ZG7YojsFhL4p+aPlftFDtyY
	 JJUEgW9+O5LONeiqsjxJ6F7aCWCzbmLu/hvYtpOX2OcZoyNBwzcIlv2mlV5raX9oRh
	 dkKTi9Kl/tqo3EXqhvkniNdDHBltBJMVmLScTbpHPK2P/kefH0aEFh0QIFktPXjDqg
	 +eToWYHHN0Uhw==
Subject: Re: [PATCH net 3/3] dpaa2-eth: increase the timeouts for QBMan
 software portal commands
From: netdev-bot+sashiko@kernel.org
To: ioana.ciornei@nxp.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 chleroy@kernel.org, linuxppc-dev@lists.ozlabs.org
Date: Fri, 18 Dec 2026 17:22:58 +0000
Message-ID: <179761457887.3147.14850097077608134170@kernel.org>
In-Reply-To: <20261214165246.4117056-4-ioana.ciornei@nxp.com>
References: <20261214165246.4117056-4-ioana.ciornei@nxp.com>
X-sashiko-severity: Medium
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message misdescribes what the
  DPAA2_ETH_SWP_BUSY_RETRIES change does.
- [Medium] The patch raises DPAA2_ETH_SWP_BUSY_RETRIES to 10000 but
  leaves its twin DPAA2_SWITCH_SWP_BUSY_RETRIES…
- [Medium] The fix is only a heuristic mitigation.
- [Low] Raising loopvar in qbman_swp_mc_complete() from 2000 to 10000
  makes the worst-case spin about 5x longer (10001 polls instead of…

--

dpaa2-eth: increase the timeouts for QBMan software portal commands

This commit raises DPAA2_ETH_SWP_BUSY_RETRIES from 1000 to 10000 and the
qbman_swp_mc_complete() poll limit from 2000 to 10000. The goal is to avoid
QBMan portal command timeouts on LX2160A, where FlexSPI reads can stall the
shared interconnect path and stop network traffic.

> - The portal operations retried by the dpaa2-eth driver while -EBUSY
>   is returned (re-arming the channel notifications, waiting for a valid
>   dequeue response, releasing and acquiring buffers) can exceed the
>   DPAA2_ETH_SWP_BUSY_RETRIES limit of 1000. The driver then gives up
>   even though the portal would have become available shortly after.

[Severity: Medium]
Is this description accurate for the rearm and acquire paths?

qbman_swp_mc_start() can't return NULL, because qbman_get_cmd() is just:

    return p->addr_cena + offset;

That makes this -EBUSY branch dead code in qbman_swp_CDAN_set(),
qbman_swp_alt_fq_state() and qbman_swp_acquire():

	p = qbman_swp_mc_start(s);
	if (!p)
		return -EBUSY;

When the command times out in qbman_swp_mc_complete(), these functions
return -EIO instead.

So the rearm loop in dpaa2_eth_poll() never runs a second time:

	} while (err == -EBUSY && retries++ < DPAA2_ETH_SWP_BUSY_RETRIES);

The same is true of the acquire retry loop in dpaa2_eth_drain_bufs(). Raising
the constant doesn't change how either loop behaves.

DPAA2_ETH_SWP_BUSY_RETRIES only matters for dpaa2_io_service_release() (RCR
full), dpaa2_io_service_pull_channel() (VDQ busy) and the wait for a valid
dequeue response. For the traffic stop caused by a failed rearm, only the
loopvar change in qbman-portal.h seems to have any effect.

Could the commit message say which hunk fixes which failure? Otherwise a
backport could pick up only the dpaa2-eth.h part and miss the rearm fix.

> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
> index 3e0acd15549e9..8f6db8f69d431 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
> @@ -371,7 +371,7 @@ static inline struct dpaa2_faead *dpaa2_get_faead(void *buf_addr, bool swa)
>   * hardware becomes unresponsive, but not give up too easily if
>   * the portal really is busy for valid reasons
>   */
> -#define DPAA2_ETH_SWP_BUSY_RETRIES	1000
> +#define DPAA2_ETH_SWP_BUSY_RETRIES	10000

[Severity: Medium]
Should DPAA2_SWITCH_SWP_BUSY_RETRIES in dpaa2-switch.h be raised too? It has
the same comment and is still 1000:

#define DPAA2_SWITCH_SWP_BUSY_RETRIES		1000

dpaa2-switch also runs on LX2160A, and it uses this constant to bound the same
kinds of portal retries:

  - the dpaa2_io_service_release() -EBUSY loop in dpaa2_switch_add_bufs()
  - the dpaa2_io_service_pull_fq() -EBUSY loop in dpaa2_switch_pull_fq()
  - the valid dequeue response wait in dpaa2_switch_store_consume()

Under the FlexSPI contention described in the commit message, the switch
driver can still give up after 1000 tries. When it does, one of these happens:

  - a failed release frees the buffers instead of adding them to the pool
  - a pull dequeue fails
  - dpaa2_switch_store_consume() returns -ETIMEDOUT

The rearm loop in dpaa2_switch_poll() has the same problem as the eth one,
because qbman_swp_alt_fq_state() never returns -EBUSY. In both drivers, only
the shared qbman_swp_mc_complete() change helps the rearm path.

>  
>  /* Driver statistics, other than those in struct rtnl_link_stats64.
>   * These are usually collected per-CPU and aggregated by ethtool.
> diff --git a/drivers/soc/fsl/dpio/qbman-portal.h b/drivers/soc/fsl/dpio/qbman-portal.h
> index b23883dd2725f..7af5bd00c2a40 100644
> --- a/drivers/soc/fsl/dpio/qbman-portal.h
> +++ b/drivers/soc/fsl/dpio/qbman-portal.h
> @@ -539,7 +539,7 @@ static inline int qbman_swp_CDAN_set_context_enable(struct qbman_swp *s,
>  static inline void *qbman_swp_mc_complete(struct qbman_swp *swp, void *cmd,
>  					  u8 cmd_verb)
>  {
> -	int loopvar = 2000;
> +	int loopvar = 10000;

[Severity: Medium]
Will a larger iteration count be enough to stop the traffic stop from coming
back?

qbman_swp_mc_complete() is still a busy-poll bounded only by an iteration
count, with no time limit:

	do {
		cmd = qbman_swp_mc_result(swp);
	} while (!cmd && loopvar--);

According to the commit message, FlexSPI traffic can stall each of these
polls. So 10000 iterations is not a fixed amount of time, and a longer or
heavier FlexSPI read could still run past it.

If that happens, there is still no recovery:

dpaa2_eth_poll()
  napi_complete_done()
  dpaa2_io_service_rearm()
    qbman_swp_CDAN_enable()
      qbman_swp_CDAN_set()
        qbman_swp_mc_complete()   <- returns NULL
      returns -EIO

The rearm loop in dpaa2_eth_poll() only retries on -EBUSY, so it exits with
WARN_ONCE. CDAN for that channel then stays disabled, and the channel is never
serviced again.

Could a timed-out rearm be made recoverable, for example by retrying or
rescheduling on -EIO? Another option is to bound the poll by time, the way
read_poll_timeout_atomic() does. Because of the Fixes: tags, stable kernels
would otherwise get only this mitigation.

[Severity: Low]
This poll runs with local interrupts disabled. dpaa2_io_service_rearm(),
dpaa2_io_service_acquire() and the query helpers all reach it under:

	spin_lock_irqsave(&d->lock_mgmt_cmd, irqflags);

Going from 2000 to 10000 makes the worst-case IRQs-off spin about 5x longer.
That worst case happens under the FlexSPI stalls this patch targets, and
dpaa2_io_service_rearm() runs on every NAPI completion.

Is the longer IRQs-off time acceptable here? If it is, could the commit
message mention the tradeoff?

>  
>  	qbman_swp_mc_submit(swp, cmd, cmd_verb);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214165246.4117056-1-ioana.ciornei%40nxp.com

