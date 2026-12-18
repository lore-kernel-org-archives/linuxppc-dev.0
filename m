Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0846606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 11:51:50 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrQx1400cz3bpM;
	Fri, 18 Dec 2026 22:51:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797591657;
	cv=none; b=lZg64WjING8/0ELMXBR61FdKlhNtqEnXdiHsD3U/N0eSXNQImdM972uSMF8l4NcZjhGVCQfxODx8rGHOcNTOZTs2H8KyavW2nwtdeG61XfTXxakt0dBLBmc61ZjEItOvzk0b3QbIlgS19PlWOCsVfKXt+GBaKlVjxjS9UhLWSQpUxSU9S0iCsAKxQKGcLFCxKQqpUs/M3snnrxlS7JrBJcvN3Wu9Al9IPDEauovg5ckXcPoXDllMvCpKOmot48uarD1ESVjTEBYI5RcrBA0FB/PJaC07Hhv89iy8A3ggsDme7izntGY/ggV7aoUntGn65h9MXctVKp1JZSbCrpWgAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797591657; c=relaxed/relaxed;
	bh=wXelK+GIlL+hlPvAMban78trDD/6lK8AmzHBZFB/wqc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Pf+260SfiTJEAoZijQOERpYPGggkGp/PbclYbhoqd12yISksDgBJi+2Vl1dL4oSj8+PVjxM0vn1/nI11ZCui3Xz3yjizFvjHmTl8LELBQ8cmBbbsvawTQ3AB5JO8ijQNzda2ZeZYeHFFzqif2UDLgpwo8FUBuqPRKgeMIhS2QSw0WlaRh9lCCHfHnztKkpL0OGLHF4SF1EazBZWNRRjORfN4rd9xHIO4TWJjgrWSeO/dM7oslK5OwXcl18koO9dRdlmYtzfCOnycOcUbRSaq7ygH9VJdEea6wHqGDdKydTtYkUfwH3r1fD6WnKdTVkAhH40nFXbbc85rZdNgEm08CA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=open-hieco.net; spf=pass (client-ip=115.124.28.218; helo=out28-218.mail.aliyun.com; envelope-from=likunyu@open-hieco.net; receiver=lists.ozlabs.org) smtp.mailfrom=open-hieco.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=open-hieco.net (client-ip=115.124.28.218; helo=out28-218.mail.aliyun.com; envelope-from=likunyu@open-hieco.net; receiver=lists.ozlabs.org)
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrPpF4jZ2z3bZf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 22:00:51 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436261|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0212642-0.00754688-0.971189;FP=18102197811556392154|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=25;RT=25;SR=0;TI=SMTPD_---.kQwkZBo_1797591634;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kQwkZBo_1797591634 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 19:00:35 +0800
Message-ID: <58d4b633-19ff-417b-947f-59044d6ce142@open-hieco.net>
Date: Fri, 18 Dec 2026 19:00:39 +0800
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
Subject: Re: [RFC PATCH v3 05/13] MIPS: Initialize sbm topology on multi-node
 systems
To: K Prateek Nayak <kprateek.nayak@amd.com>,
 Peter Zijlstra <peterz@infradead.org>, Chen Yu <yu.c.chen@intel.com>,
 Tim Chen <tim.c.chen@linux.intel.com>, Ingo Molnar <mingo@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>,
 linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-mips@vger.kernel.org, loongarch@lists.linux.dev,
 driver-core@lists.linux.dev, Thomas Bogendoerfer
 <tsbogend@alpha.franken.de>, Huacai Chen <chenhuacai@kernel.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>
References: <20261001192849.74788-1-kprateek.nayak@amd.com>
 <20261001192849.74788-6-kprateek.nayak@amd.com>
Content-Language: en-US
From: Li kunyu <likunyu@open-hieco.net>
In-Reply-To: <20261001192849.74788-6-kprateek.nayak@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Prateek,

On 10/2/2026 3:28 AM, K Prateek Nayak wrote:
> For MIPS systems that support NUMA, configure the sparsebitmap (sbm)
> topology.
> 
> The two systems that toggle NUMA - loongson64 and sgi-ip27, find the
> number of nodes and the maximum threads present in an instance. The
> data structures used to parse the topology are marked __initdata to
> allow reclaim post init.
> 
> In both cases - loongson64 and sgi-ip27, loongson3_smp_setup() and
> node_scan_cpus() sets node IDs for all possible CPUs ensuring
> configure_sbm_topology() captures the full possible system.
> 
> arch_sbm_cpu_instance_id() returns the cpu_to_node() mapping to derive
> the instance ID and group the CPUs sharing the node on the same sbm
> instance (leaf).
> 
> Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
> ---
> Tested on QEMU with loongson3_defconfig from
> https://gitlab.postmarketos.org/royka1/linux/-/blob/apollo-7.1.0-r3/arch/mips/configs/loongson3_defconfig?ref_type=tags
> 
> QEMU cmdline:
> 
>   qemu-system-mips64el \
>   -M loongson3-virt,accel=tcg \
>   -smp sockets=2,cores=4 \
>   -cpu Loongson-3A1000 \
>   -kernel vmlinux \
>   -append "console=ttyS0 root=/dev/ram" \
>   -nographic
> ---
>  arch/mips/include/asm/topology.h |  6 +++++
>  arch/mips/kernel/topology.c      | 43 ++++++++++++++++++++++++++++++++
>  arch/mips/loongson64/smp.c       |  3 +++
>  arch/mips/sgi-ip27/ip27-smp.c    |  3 +++
>  4 files changed, 55 insertions(+)
> 
> diff --git a/arch/mips/include/asm/topology.h b/arch/mips/include/asm/topology.h
> index 5158c802eb65..7a57cbd59819 100644
> --- a/arch/mips/include/asm/topology.h
> +++ b/arch/mips/include/asm/topology.h
> @@ -21,4 +21,10 @@ extern struct cpumask __cpu_primary_thread_mask;
>  #define cpu_primary_thread_mask ((const struct cpumask *)&__cpu_primary_thread_mask)
>  #endif
>  
> +#ifdef CONFIG_NUMA
> +extern void configure_sbm_topology(void);
> +#else /* !CONFIG_NUMA */
> +static void __maybe_unused configure_sbm_topology(void) { }
> +#endif /* CONFIG_NUMA */
> +
>  #endif /* __ASM_TOPOLOGY_H */
> diff --git a/arch/mips/kernel/topology.c b/arch/mips/kernel/topology.c
> index 9429d85a4703..729a811e8b99 100644
> --- a/arch/mips/kernel/topology.c
> +++ b/arch/mips/kernel/topology.c
> @@ -5,9 +5,52 @@
>  #include <linux/node.h>
>  #include <linux/nodemask.h>
>  #include <linux/percpu.h>
> +#include <linux/sbm.h>
>  
>  static DEFINE_PER_CPU(struct cpu, cpu_devices);
>  
> +#ifdef CONFIG_NUMA
> +/* sbm setup data - only needed during init */
> +static struct cpumask cpu_sbm_setup_map __initdata;
> +static int __node_thread_count[NR_CPUS] __initdata;
> +
> +int arch_sbm_cpu_instance_id(int cpu)
> +{
> +	return cpu_to_node(cpu);
> +}
> +
> +void __init configure_sbm_topology(void)
> +{
> +	int num_sbm_instances, max_threads_per_instance = 1;
> +	int i;
> +
> +	for_each_possible_cpu(i) {
> +		bool found = false;
> +		int j;
> +
> +		for_each_cpu(j, &cpu_sbm_setup_map) {
> +			if (cpu_to_node(i) == cpu_to_node(j)) {
> +				found = true;
> +				break;
> +			}
> +		}
> +
> +		if (!found) {
> +			cpumask_set_cpu(i, &cpu_sbm_setup_map);
> +			__node_thread_count[i] = 1;
> +			continue;
> +		}
> +
> +		__node_thread_count[j] += 1;
> +		max_threads_per_instance = max(max_threads_per_instance,
> +					       __node_thread_count[j]);
> +	}
> +
> +	num_sbm_instances = cpumask_weight(&cpu_sbm_setup_map);
> +	sbm_set_topology(num_sbm_instances, max_threads_per_instance);
> +}

I checked the subsequent patches in this series and noticed that
cpu_sbm_setup_map is not used. Do you think changing configure_sbm_topology() to
the form below changes the original logic?

void __init configure_sbm_topology(void)
{
	int num_sbm_instances = 0;
	int max_threads_per_instance = 1;
	int nid;

	for_each_node(nid) {
		int count = cpumask_weight_and(cpumask_of_node(nid),
					  cpu_possible_mask);
		if (!count)
			continue;

		num_sbm_instances++;
		max_threads_per_instance =
			max(max_threads_per_instance, count);
	}

	sbm_set_topology(num_sbm_instances, max_threads_per_instance);
}

For this series of patches, I came up with an idea. For example, we could define
struct cpumask nohz_llc[llc_size] and associate each entry with the
corresponding LLC scheduling domain. When a global NOHZ mask is needed, we can
merge the per-LLC masks into a complete NOHZ mask (for example, by tracking a
NOHZ_LLC state; if nothing has changed in NOHZ_LLC, we can keep using the
previous NOHZ mask). Would this simplify the topology handling and improve most
scenarios? What do you think of this idea?

> +#endif /* CONFIG_NUMA */
> +
>  static int __init topology_init(void)
>  {
>  	int i, ret;
> diff --git a/arch/mips/loongson64/smp.c b/arch/mips/loongson64/smp.c
> index e584299d0fde..22174ae2b574 100644
> --- a/arch/mips/loongson64/smp.c
> +++ b/arch/mips/loongson64/smp.c
> @@ -17,6 +17,7 @@
>  #include <asm/smp.h>
>  #include <asm/time.h>
>  #include <asm/tlbflush.h>
> +#include <asm/topology.h>
>  #include <asm/cacheflush.h>
>  #include <loongson.h>
>  #include <loongson_regs.h>
> @@ -493,6 +494,8 @@ static void __init loongson3_smp_setup(void)
>  	if (smp_group[0])
>  		ipi_write_enable(0);
>  
> +	configure_sbm_topology();
> +
>  	cpu_set_core(&cpu_data[0],
>  		     cpu_logical_map(0) % loongson_sysconf.cores_per_package);
>  	cpu_data[0].package = cpu_logical_map(0) / loongson_sysconf.cores_per_package;
> diff --git a/arch/mips/sgi-ip27/ip27-smp.c b/arch/mips/sgi-ip27/ip27-smp.c
> index 62733e049570..244f8d987f13 100644
> --- a/arch/mips/sgi-ip27/ip27-smp.c
> +++ b/arch/mips/sgi-ip27/ip27-smp.c
> @@ -15,6 +15,7 @@
>  #include <asm/page.h>
>  #include <asm/processor.h>
>  #include <asm/ptrace.h>
> +#include <asm/topology.h>
>  #include <asm/sn/agent.h>
>  #include <asm/sn/arch.h>
>  #include <asm/sn/gda.h>
> @@ -80,6 +81,8 @@ void cpu_node_probe(void)
>  		highest = node_scan_cpus(nasid, highest);
>  	}
>  
> +	configure_sbm_topology();
> +
>  	printk("Discovered %d cpus on %d nodes\n", highest + 1, num_online_nodes());
>  }
>  

-- 
thanks,
kunyu


